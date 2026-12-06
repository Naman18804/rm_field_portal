import 'package:rm_field_portal/models/activity_log_item.dart';
import 'package:rm_field_portal/models/customer.dart';
import 'package:rm_field_portal/models/follow_up_task.dart';

/// Hardcoded static dataset for Stage 1 UI rendering.
abstract final class MockPortalData {
  static const String rmName = 'Rahul Sharma';
  static const String rmInitials = 'RS';
  static const String assignedLeadsCount = '14';
  static const String monthlyTargetValue = '₹18.5L';

  static const List<FollowUpTask> todayFollowUps = [
    FollowUpTask(
      customerName: 'Vikramaditya Mehta',
      taskType: 'KYC Review',
      dueTime: '11:30 AM',
      tone: StatusTone.pending,
    ),
    FollowUpTask(
      customerName: 'Ananya Deshmukh',
      taskType: 'Home Loan Pitch',
      dueTime: '02:15 PM',
      tone: StatusTone.hot,
    ),
    FollowUpTask(
      customerName: 'Rohan Kulkarni',
      taskType: 'Mandate Sign-off',
      dueTime: '04:45 PM',
      tone: StatusTone.success,
    ),
  ];

  static const List<Customer> customers = [
    Customer(
      cif: '88492014',
      name: 'Vikramaditya Mehta',
      segment: 'Wealth Select • HNI',
      status: CustomerStatus.hot,
      location: 'Thane West',
      mobile: '+91 98204 51290',
      email: 'v.mehta@enterprise-mail.in',
      panStatus: 'Verified (E-KYC Complete)',
      currentProduct: 'Privilege Savings & Wealth Demat',
      eligibleLimit: '₹45.0 Lakhs (Pre-Approved)',
      activityLogs: [
        ActivityLogItem(
          title: 'Field Visit — Office Premise',
          summary:
              'Discussed ₹45L business expansion line and collected audited balance sheet.',
          dateStamp: '02 Dec • 03:30 PM',
          statusLabel: 'Completed',
          tone: StatusTone.success,
        ),
        ActivityLogItem(
          title: 'Follow-up Call — Rate Quote',
          summary:
              'Shared updated ROI grid and processing fee waiver eligibility.',
          dateStamp: '29 Nov • 11:15 AM',
          statusLabel: 'Pending Docs',
          tone: StatusTone.pending,
        ),
        ActivityLogItem(
          title: 'Lead Assigned via Branch Referral',
          summary:
              'Referred by Thane West Branch Manager for Wealth Select upgrade.',
          dateStamp: '25 Nov • 09:45 AM',
          statusLabel: 'Initiated',
          tone: StatusTone.navy,
        ),
      ],
    ),
    Customer(
      cif: '77419082',
      name: 'Ananya Deshmukh',
      segment: 'Salaried • Corporate Tier 1',
      status: CustomerStatus.verified,
      location: 'Bandra Kurla Complex',
      mobile: '+91 98192 33041',
      email: 'ananya.d@fintechcorp.co.in',
      panStatus: 'Verified',
      currentProduct: 'Corporate Salary & Sapphiro Card',
      eligibleLimit: '₹28.5 Lakhs',
      activityLogs: [
        ActivityLogItem(
          title: 'Home Loan Eligibility Review',
          summary:
              'Validated salary slips and CIBIL score (804) for pre-sanction letter.',
          dateStamp: '03 Dec • 05:00 PM',
          statusLabel: 'Verified',
          tone: StatusTone.success,
        ),
        ActivityLogItem(
          title: 'Outbound Advisory Call',
          summary:
              'Scheduled property document verification with legal desk.',
          dateStamp: '30 Nov • 01:20 PM',
          statusLabel: 'Follow-up',
          tone: StatusTone.pending,
        ),
        ActivityLogItem(
          title: 'Digital KYC Completed',
          summary: 'Aadhaar & PAN biometric check cleared in first attempt.',
          dateStamp: '26 Nov • 10:10 AM',
          statusLabel: 'Approved',
          tone: StatusTone.success,
        ),
      ],
    ),
    Customer(
      cif: '66201945',
      name: 'Rohan Kulkarni',
      segment: 'SME Business Owner',
      status: CustomerStatus.pendingKyc,
      location: 'Powai',
      mobile: '+91 97691 88412',
      email: 'rohan@kulkarnilogistics.in',
      panStatus: 'Pending Re-verification',
      currentProduct: 'Current Account Pro',
      eligibleLimit: '₹32.0 Lakhs',
      activityLogs: [
        ActivityLogItem(
          title: 'GST & Address Proof Requested',
          summary:
              'Requested updated Udyam certificate and warehouse lease copy.',
          dateStamp: '01 Dec • 04:10 PM',
          statusLabel: 'Pending',
          tone: StatusTone.pending,
        ),
        ActivityLogItem(
          title: 'Doorstep Visit — Powai Plaza',
          summary:
              'Demonstrated Trade Emerge portal and POS settlement cycle.',
          dateStamp: '27 Nov • 02:40 PM',
          statusLabel: 'Completed',
          tone: StatusTone.success,
        ),
        ActivityLogItem(
          title: 'Initial Discovery Call',
          summary: 'Captured monthly cash-flow requirements and OD interest.',
          dateStamp: '22 Nov • 12:00 PM',
          statusLabel: 'Logged',
          tone: StatusTone.navy,
        ),
      ],
    ),
    Customer(
      cif: '55194320',
      name: 'Meera Nair',
      segment: 'Affluent • NRI Banking',
      status: CustomerStatus.hot,
      location: 'Lower Parel',
      mobile: '+91 99201 77430',
      email: 'meera.nair@globalventures.com',
      panStatus: 'Verified',
      currentProduct: 'NRE / NRO Premier Portfolio',
      eligibleLimit: '₹60.0 Lakhs',
      activityLogs: [
        ActivityLogItem(
          title: 'Portfolio Rebalancing Meeting',
          summary:
              'Reviewed FCNR deposit renewal and sovereign gold bond allocation.',
          dateStamp: '02 Dec • 11:00 AM',
          statusLabel: 'Hot Lead',
          tone: StatusTone.hot,
        ),
        ActivityLogItem(
          title: 'Video KYC Session',
          summary: 'Completed overseas address attestation remotely.',
          dateStamp: '28 Nov • 06:15 PM',
          statusLabel: 'Verified',
          tone: StatusTone.success,
        ),
        ActivityLogItem(
          title: 'RM Onboarding Welcome Call',
          summary: 'Introduced dedicated wealth desk contact details.',
          dateStamp: '20 Nov • 04:30 PM',
          statusLabel: 'Completed',
          tone: StatusTone.navy,
        ),
      ],
    ),
    Customer(
      cif: '44903118',
      name: 'Siddharth Joshi',
      segment: 'Retail • Auto & Personal',
      status: CustomerStatus.closed,
      location: 'Andheri East',
      mobile: '+91 98330 61209',
      email: 'siddharth.j@designworks.in',
      panStatus: 'Verified',
      currentProduct: 'Instant Personal Loan (Disbursed)',
      eligibleLimit: '₹12.0 Lakhs',
      activityLogs: [
        ActivityLogItem(
          title: 'Loan Disbursed Successfully',
          summary: '₹10.5L credited via instant e-mandate and digital sign-off.',
          dateStamp: '01 Dec • 01:05 PM',
          statusLabel: 'Closed',
          tone: StatusTone.success,
        ),
        ActivityLogItem(
          title: 'Sanction Letter Accepted',
          summary: 'Customer accepted 48-month tenure terms via portal.',
          dateStamp: '29 Nov • 03:45 PM',
          statusLabel: 'Approved',
          tone: StatusTone.success,
        ),
        ActivityLogItem(
          title: 'Branch Desk Consultation',
          summary: 'Compared fixed vs reducing rate options in detail.',
          dateStamp: '24 Nov • 11:30 AM',
          statusLabel: 'Completed',
          tone: StatusTone.navy,
        ),
      ],
    ),
    Customer(
      cif: '33847219',
      name: 'Kavita Iyer',
      segment: 'Business Banking • MSME',
      status: CustomerStatus.verified,
      location: 'Vashi, Navi Mumbai',
      mobile: '+91 98211 40987',
      email: 'kavita@iyerpharma.co.in',
      panStatus: 'Verified',
      currentProduct: 'Working Capital Overdraft',
      eligibleLimit: '₹50.0 Lakhs',
      activityLogs: [
        ActivityLogItem(
          title: 'Annual Stock Statement Collected',
          summary:
              'Physical verification completed at Vashi APMC distribution unit.',
          dateStamp: '30 Nov • 02:00 PM',
          statusLabel: 'Verified',
          tone: StatusTone.success,
        ),
        ActivityLogItem(
          title: 'Limit Enhancement Pitch',
          summary: 'Proposed ₹15L seasonal credit limit top-up for Q4.',
          dateStamp: '25 Nov • 04:20 PM',
          statusLabel: 'Interested',
          tone: StatusTone.hot,
        ),
        ActivityLogItem(
          title: 'Quarterly Relationship Check-in',
          summary: 'Reviewed FX remittance fees and vendor payout automation.',
          dateStamp: '18 Nov • 10:40 AM',
          statusLabel: 'Completed',
          tone: StatusTone.navy,
        ),
      ],
    ),
  ];
}
