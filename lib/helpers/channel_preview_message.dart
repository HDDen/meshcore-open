import '../models/channel_message.dart';
import 'channel_message_timeline_helper.dart';

/// A preview follows reception time, independently of transcript ordering.
ChannelMessage? latestReceivedChannelPreview(
  Iterable<ChannelMessage> messages,
) {
  ChannelMessage? latest;
  for (final message in messages) {
    if (latest == null ||
        ChannelMessageTimelineHelper.compare(message, latest) > 0) {
      latest = message;
    }
  }
  return latest;
}
