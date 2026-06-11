import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/employee_LeaveApprovedReqRej_Data.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/employee_LeavesData.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_LeavsCard.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_leave_history_card.dart';
import 'package:pmch/EmployeeManagment/employee_LeaveDetailsScreen.dart';

class EmployeeLeaves extends StatefulWidget {
  const EmployeeLeaves({super.key});

  @override
  State<EmployeeLeaves> createState() => _EmployeeLeavesState();
}

class _EmployeeLeavesState extends State<EmployeeLeaves> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    // ── Uses its own SingleChildScrollView so parent Expanded works fine ──
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Summary Cards ──────────────────────────────────────────────
          ...leaveList.map((leave) => LeaveCard(leave: leave)),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Leave History",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: "Inter",
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ── Sub Tabs ───────────────────────────────────────────────────
          Row(
            children: [
              _buildTab("Requested", 0),
              _buildTab("Approved", 1),
              _buildTab("Rejected", 2),
            ],
          ),

          const Divider(height: 1, color: Color(0xFFE4E7EC)),

          const SizedBox(height: 16),

          // ── Tab Content ────────────────────────────────────────────────
          if (selectedTab == 0) const RequestedLeavesTab(),
          if (selectedTab == 1) const ApprovedLeavesTab(),
          if (selectedTab == 2) const RejectedLeavesTab(),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    final isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected
                    ? const Color(0xFF635BFF)
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? const Color(0xFF635BFF)
                  : const Color(0xFF667085),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Requested Tab ──────────────────────────────────────────────────────────────
class RequestedLeavesTab extends StatelessWidget {
  const RequestedLeavesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...requestedLeaves.map(
          (leave) => InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LeaveDetailsScreen(leave: leave),
              ),
            ),
            child: LeaveHistoryCard(leave: leave),
          ),
        ),
        const SizedBox(height: 20),
        const Divider(color: Color(0xFFE5E7EB), thickness: 1),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ── Approved Tab ───────────────────────────────────────────────────────────────
class ApprovedLeavesTab extends StatelessWidget {
  const ApprovedLeavesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: approvedLeaves.map((leave) {
        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => LeaveDetailsScreen(leave: leave)),
          ),
          child: LeaveHistoryCard(leave: leave),
        );
      }).toList(),
    );
  }
}

// ── Rejected Tab ───────────────────────────────────────────────────────────────
class RejectedLeavesTab extends StatelessWidget {
  const RejectedLeavesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: rejectedLeaves.map((leave) {
        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => LeaveDetailsScreen(leave: leave)),
          ),
          child: LeaveHistoryCard(leave: leave),
        );
      }).toList(),
    );
  }
}
