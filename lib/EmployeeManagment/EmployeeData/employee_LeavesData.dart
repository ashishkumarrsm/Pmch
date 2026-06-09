class LeaveModel {
  final String title;
  final int usedLeaves;
  final int totalLeaves;
  final String duration;
  final String note;
  final String yearlyInfo;

  LeaveModel({
    required this.title,
    required this.usedLeaves,
    required this.totalLeaves,
    required this.duration,
    required this.note,
    required this.yearlyInfo,
  });
}

final List<LeaveModel> leaveList = [
  LeaveModel(
    title: "Casual Leave (CL)",
    usedLeaves: 10,
    totalLeaves: 13,
    duration: "Jul-Dec",
    note: "No Carry Forward",
    yearlyInfo: "26 per year (13/half-year)",
  ),

  LeaveModel(
    title: "Restricted Leave (RH)",
    usedLeaves: 2,
    totalLeaves: 3,
    duration: "Jan-Dec",
    note: "No Carry Forward",
    yearlyInfo: "3 days per calendar year",
  ),
  LeaveModel(
    title: "Comp Off Leave",
    usedLeaves: 0,
    totalLeaves: 1,
    duration: "Jan-Jun",
    note: "Short Validity",
    yearlyInfo: "Valid 2 months from earned date",
  ),
];
