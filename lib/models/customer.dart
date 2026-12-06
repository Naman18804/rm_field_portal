import 'package:rm_field_portal/models/activity_log_item.dart';

/// Lead/customer lifecycle status rendered in badges and filter chips.
enum CustomerStatus {
  hot('HOT'),
  verified('VERIFIED'),
  pendingKyc('PENDING KYC'),
  closed('CLOSED');

  const CustomerStatus(this.badgeLabel);

  final String badgeLabel;
}

/// Filter options shown in the Customer Directory horizontal chip strip.
enum CustomerFilter {
  all('All'),
  hotLeads('Hot Leads'),
  pendingKyc('Pending KYC'),
  closed('Closed');

  const CustomerFilter(this.baseLabel);

  final String baseLabel;
}

/// Structured customer/lead domain model for the RM Field Portal.
class Customer {
  const Customer({
    required this.cif,
    required this.name,
    required this.segment,
    required this.status,
    required this.location,
    required this.mobile,
    required this.email,
    required this.panStatus,
    required this.currentProduct,
    required this.eligibleLimit,
    required this.activityLogs,
  });

  final String cif;
  final String name;
  final String segment;
  final CustomerStatus status;
  final String location;
  final String mobile;
  final String email;
  final String panStatus;
  final String currentProduct;
  final String eligibleLimit;
  final List<ActivityLogItem> activityLogs;

  /// Computes up to two uppercase initials from the customer name.
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
