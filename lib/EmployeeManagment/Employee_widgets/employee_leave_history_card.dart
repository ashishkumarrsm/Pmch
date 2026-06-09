import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/employee_LeaveApprovedReqRej_Data.dart';

class LeaveHistoryCard extends StatelessWidget {
  final LeaveHistoryModel leave;

  const LeaveHistoryCard({super.key, required this.leave});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (leave.status) {
      case "Approved":
        bgColor = const Color(0xffDDF8E5);
        textColor = Colors.green;
        break;

      case "Rejected":
        bgColor = const Color(0xffFFE2E2);
        textColor = Colors.red;
        break;

      default:
        bgColor = const Color(0xFFFEF9C3);
        textColor = const Color(0xFFCA8A04);
    }

    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xffD0D5DD)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                leave.leaveName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  leave.status,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(child: _info("Leave Type", leave.leaveType)),
              Expanded(child: _info("Start Date", leave.startDate)),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(child: _info("End Date", leave.endDate)),
              Expanded(child: _info("Requested Days", leave.requestedDays)),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            "Leave Reason",
            style: TextStyle(color: Color(0xff667085), fontSize: 16),
          ),

          const SizedBox(height: 8),

          Text(
            leave.reason,
            style: const TextStyle(
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(color: Color(0xff667085), fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
