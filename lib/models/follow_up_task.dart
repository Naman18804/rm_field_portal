/// Visual tone for follow-up task and activity status pills.
enum StatusTone {
  hot,
  success,
  pending,
  alert,
  navy,
  neutral,
}

/// Static follow-up item shown on the Executive Dashboard.
class FollowUpTask {
  const FollowUpTask({
    required this.customerName,
    required this.taskType,
    required this.dueTime,
    required this.tone,
  });

  final String customerName;
  final String taskType;
  final String dueTime;
  final StatusTone tone;
}
