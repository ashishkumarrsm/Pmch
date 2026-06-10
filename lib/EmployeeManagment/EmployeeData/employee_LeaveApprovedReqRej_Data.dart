class LeaveHistoryModel {
  final String leaveName;
  final String leaveType;
  final String startDate;
  final String endDate;
  final String requestedDays;
  final String reason;
  final String status;
  final String availableleave;
  final String appliedon;

  LeaveHistoryModel({
    required this.leaveName,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.requestedDays,
    required this.reason,
    required this.status,
    required this.availableleave,
    required this.appliedon,
  });
}

final List<LeaveHistoryModel> requestedLeaves = [
  LeaveHistoryModel(
    leaveName: "Casual Leave",
    leaveType: "Full Day",
    startDate: "12 Mar 2026",
    endDate: "13 Mar 2026",
    requestedDays: "2",
    availableleave: "4",
    appliedon: "10 Mar 2026",
    reason:
        "I am writing to request a two-day leave of absence for a family function.",
    status: "Requested",
  ),

  LeaveHistoryModel(
    leaveName: "Sick Leave",
    leaveType: "Half Day",
    startDate: "20 Apr 2026",
    endDate: "20 Apr 2026",
    requestedDays: "1",
    reason: "Feeling unwell and need medical rest for the day.",
    status: "Requested",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),

  LeaveHistoryModel(
    leaveName: "Personal Leave",
    leaveType: "Full Day",
    startDate: "05 May 2026",
    endDate: "06 May 2026",
    requestedDays: "2",
    reason: "Need leave to complete some important personal work.",
    status: "Requested",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),
];

final List<LeaveHistoryModel> approvedLeaves = [
  LeaveHistoryModel(
    leaveName: "Medical Leave",
    leaveType: "Full Day",
    startDate: "01 Jun 2026",
    endDate: "03 Jun 2026",
    requestedDays: "3",
    reason: "Medical treatment and doctor advised complete rest.",
    status: "Approved",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),

  LeaveHistoryModel(
    leaveName: "Casual Leave",
    leaveType: "Full Day",
    startDate: "10 Feb 2026",
    endDate: "11 Feb 2026",
    requestedDays: "2",
    reason: "Attending a family wedding ceremony.",
    status: "Approved",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),

  LeaveHistoryModel(
    leaveName: "Earned Leave",
    leaveType: "Full Day",
    startDate: "15 Jan 2026",
    endDate: "18 Jan 2026",
    requestedDays: "4",
    reason: "Planned vacation with family.",
    status: "Approved",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),
];

final List<LeaveHistoryModel> rejectedLeaves = [
  LeaveHistoryModel(
    leaveName: "Emergency Leave",
    leaveType: "Half Day",
    startDate: "20 May 2026",
    endDate: "20 May 2026",
    requestedDays: "1",
    reason: "Personal emergency at home.",
    status: "Rejected",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),

  LeaveHistoryModel(
    leaveName: "Casual Leave",
    leaveType: "Full Day",
    startDate: "08 Mar 2026",
    endDate: "10 Mar 2026",
    requestedDays: "3",
    reason: "Requested leave during a critical work period.",
    status: "Rejected",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),

  LeaveHistoryModel(
    leaveName: "Special Leave",
    leaveType: "Full Day",
    startDate: "25 Apr 2026",
    endDate: "27 Apr 2026",
    requestedDays: "3",
    reason: "Insufficient leave balance available.",
    status: "Rejected",
    availableleave: "4",
    appliedon: "10 Mar 2026",
  ),
];
