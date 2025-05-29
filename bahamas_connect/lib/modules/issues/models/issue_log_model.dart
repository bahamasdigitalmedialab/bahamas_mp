class IssueLog {
  final String open;
  final String inProgress;
  final dynamic resolved;

  IssueLog({
    this.open = "",
    this.inProgress = "",
    this.resolved = "",
  });

  factory IssueLog.fromJson(Map<String, dynamic> json) {
    return IssueLog(
      open: json['Open'],
      inProgress: json['InProgress'] ?? json['In Progress'], // support both key styles
      resolved: json['Resolved'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Open': open,
      'In Progress': inProgress,
      'Resolved': resolved,
    };
  }

  // Helper method to get display text for each log
  String getDisplayTime(String logKey) {
    switch (logKey) {
      case 'Open':
        return open;
      case 'In Progress':
        return inProgress;
      case 'Resolved':
        return resolved;
        // return resolved != null ? formatTime(resolved) : 'Not available';
      default:
        return 'Not available';
    }
  }

  static String formatTime(String isoTime) {
    // You can use package:intl for better formatting
    final DateTime dt = DateTime.parse(isoTime);
    return dt.toLocal().toString().split('.')[0];
  }
}