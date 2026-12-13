import 'package:flutter/material.dart';

enum UserRole { donor, recipient, organization, admin }

enum Urgency { normal, high, urgent }

enum ListingKind { request, donation }

enum PillKind { purple, green, amber, pink }

const List<String> kPurposes = [
  'General',
  'Zakat',
  'Sadaqah',
  'Emergency',
  'Food',
  'Medical',
];

String roleLabel(UserRole r) {
  if (r == UserRole.donor) return 'Donor';
  if (r == UserRole.recipient) return 'Recipient';
  if (r == UserRole.organization) return 'Organization';
  return 'Administrator';
}

String initialsOf(String name) {
  final parts =
      name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts[0][0].toUpperCase();
  return (parts[0][0] + parts[1][0]).toUpperCase();
}

/// The person using the app right now (kept in memory only).
class Session {
  static UserRole role = UserRole.donor;
  static String name = 'Amna Bilal';
  static String city = 'Sahiwal';
  static String phone = '';

  static String defaultName(UserRole r) {
    if (r == UserRole.donor) return 'Amna Bilal';
    if (r == UserRole.recipient) return 'Hina Qureshi';
    if (r == UserRole.organization) return 'Noor Welfare Trust';
    return 'Administrator';
  }

  static void start(UserRole r,
      {String? userName, String? city, String? phone}) {
    role = r;
    final typed = (userName ?? '').trim();
    name = typed.isEmpty ? defaultName(r) : typed;
    if (city != null && city.trim().isNotEmpty) Session.city = city.trim();
    if (phone != null) Session.phone = phone.trim();
  }
}

/// A request (someone needs items) or a donation (someone gives items).
class Listing {
  const Listing({
    required this.id,
    required this.kind,
    required this.title,
    required this.owner,
    required this.ownerType,
    required this.distance,
    required this.purpose,
    required this.quantity,
    required this.icon,
    required this.description,
    this.verified = true,
    this.city = 'Sahiwal',
    this.urgency = Urgency.normal,
    this.condition = 'Good',
    this.needed = '',
    this.aiNote,
  });

  final String id;
  final ListingKind kind;
  final String title;
  final String owner;
  final String ownerType;
  final String distance;
  final String purpose;
  final int quantity;
  final IconData icon;
  final String description;
  final bool verified;
  final String city;
  final Urgency urgency;
  final String condition;
  final String needed;
  final String? aiNote;
}

/// Lines starting with "!" are shown as a warning.
class MatchItem {
  const MatchItem(this.listing, this.strength, this.reasons);

  final Listing listing;
  final String strength;
  final List<String> reasons;
}

/// A row in "My donations" or "My requests".
class MyEntry {
  const MyEntry({
    required this.title,
    required this.subtitle,
    required this.status,
    required this.badge,
    required this.kind,
    required this.icon,
    required this.progress,
    required this.group,
  });

  final String title;
  final String subtitle;
  final String status;
  final String badge;
  final PillKind kind;
  final IconData icon;
  final double progress;

  /// 0 open, 1 matched or in delivery, 2 completed
  final int group;
}

class AlertItem {
  AlertItem({
    required this.title,
    required this.body,
    required this.time,
    required this.kind,
    required this.icon,
    this.unread = false,
  });

  final String title;
  final String body;
  final String time;

  /// 0 match, 1 update, 2 urgent
  final int kind;
  final IconData icon;
  bool unread;
}

class Applicant {
  Applicant({
    required this.name,
    required this.type,
    required this.city,
    required this.applied,
    required this.contact,
    required this.phone,
    required this.address,
    required this.docs,
  });

  final String name;
  final String type;
  final String city;
  final String applied;
  final String contact;
  final String phone;
  final String address;

  /// [title, detail]
  final List<List<String>> docs;
  String status = 'Pending';
}

class ReportItem {
  ReportItem({
    required this.reason,
    required this.listing,
    required this.reporter,
    required this.time,
    required this.note,
    required this.owner,
  });

  final String reason;
  final String listing;
  final String reporter;
  final String time;
  final String note;
  final String owner;

  /// Open, In review or Resolved
  String status = 'Open';
}
