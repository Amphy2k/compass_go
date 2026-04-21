class ActivePrintJob {
  final String itemId;
  final DateTime startTime;
  final int durationSeconds;

  bool isCompleted;

  ActivePrintJob({
    required this.itemId,
    required this.startTime,
    required this.durationSeconds,
    this.isCompleted = false,
  });
}
