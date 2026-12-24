package com.meshcore.mcoadvanced

import android.annotation.SuppressLint
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import android.os.PowerManager

/** Keeps the PCM worker runnable while the display sleeps. No screen wake lock. */
class MeshseqPlaybackService : Service() {
    private var wakeLock: PowerManager.WakeLock? = null

    companion object {
        private const val channelId = "meshseq_playback"
        private const val notificationId = 4103
        @Volatile var lastError: Exception? = null
            private set

        fun start(context: Context) {
            lastError = null
            val intent = Intent(context, MeshseqPlaybackService::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) context.startForegroundService(intent)
            else context.startService(intent)
        }

        fun stop(context: Context) {
            context.stopService(Intent(context, MeshseqPlaybackService::class.java))
            lastError = null
        }
    }

    @SuppressLint("WakelockTimeout") // Released on pause/close; repeat has no time limit.
    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        try {
            val manager = getSystemService(NotificationManager::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                manager.createNotificationChannel(NotificationChannel(channelId,
                    getString(R.string.meshseq_playback_title), NotificationManager.IMPORTANCE_LOW))
            }
            val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) Notification.Builder(this, channelId)
                else Notification.Builder(this)
            builder.setSmallIcon(R.drawable.ic_stat_notification)
                .setContentTitle(getString(R.string.meshseq_playback_title))
                .setContentText(getString(R.string.meshseq_playback_background))
                .setCategory(Notification.CATEGORY_TRANSPORT).setOngoing(true)
            packageManager.getLaunchIntentForPackage(packageName)?.let { launch ->
                builder.setContentIntent(PendingIntent.getActivity(this, 0, launch,
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE))
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                startForeground(notificationId, builder.build(), ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK)
            } else startForeground(notificationId, builder.build())
            if (wakeLock == null) {
                wakeLock = getSystemService(PowerManager::class.java)
                    .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "mcoa:meshseq").apply {
                        setReferenceCounted(false)
                        acquire()
                    }
            }
            lastError = null
        } catch (error: Exception) {
            lastError = error
            stopSelf()
        }
        return START_NOT_STICKY
    }

    override fun onDestroy() {
        wakeLock?.let { if (it.isHeld) it.release() }
        wakeLock = null
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null
}
