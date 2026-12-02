package com.meshcore.mcoadvanced

import android.view.View

// Re-read native insets after returning from another app. Do not install an
// insets listener: Flutter must retain ownership of IME animation callbacks.
internal fun refreshKeyboardInsets(view: View) {
    view.post {
        if (view.isAttachedToWindow && view.hasWindowFocus()) {
            view.requestApplyInsets()
        }
    }
}
