import 'package:rm_field_portal/models/follow_up_task.dart';

/// Represents a single interaction entry in a customer's Activity Log timeline.
class ActivityLogItem {
  const ActivityLogItem({
    required this.title,
    required this.summary,
    required this.dateStamp,
    required this.statusLabel,
    required this.tone,
  });

  final String title;
  final String summary;
  final String dateStamp;
  final String statusLabel;
  final StatusTone tone;
}
