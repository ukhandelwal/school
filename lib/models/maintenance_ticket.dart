import 'package:flutter/material.dart';

enum TicketPriority { high, medium, low }
enum TicketStatus { open, inProgress, resolved }

class MaintenanceTicket {
  final String id;
  final String busId; // e.g., "Bus-102"
  final String title; // "Brake fluid leak"
  final String? issue;
  final DateTime reportedAt;
  final TicketPriority priority;
  TicketStatus status;
  String? reportedBy;
  final String? driverNotes;

  MaintenanceTicket({
    required this.id,
    required this.busId,
    required this.title,
    this.issue,
    required this.reportedAt,
    required this.priority,
    required this.status,
    this.reportedBy,
    this.driverNotes,
  });

  String get busLabel => '$busId: $title';
  String get reportedLabel =>
      'Reported: ${reportedAt.toIso8601String().substring(0, 10)}';
}
