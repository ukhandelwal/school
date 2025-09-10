class AdminAlert {
  final String id;
  final String message;
  final DateTime time;
  final AlertSeverity severity; // info/warn/danger

  AdminAlert({
    required this.id,
    required this.message,
    required this.time,
    required this.severity,
  });
}

enum AlertSeverity { info, warning, danger }
