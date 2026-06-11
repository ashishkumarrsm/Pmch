import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/allEmployeeData.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_Attendance.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_Leaves.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_Personal_Details.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_Shift.dart';

class EmployeeDetails extends StatefulWidget {
  final String employeeData;
  const EmployeeDetails({super.key, required this.employeeData});

  @override
  State<EmployeeDetails> createState() => _EmployeeDetailsState();
}

class _EmployeeDetailsState extends State<EmployeeDetails> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final employee = employees.firstWhere((e) => e.id == widget.employeeData);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Image.asset(
            "assets/images/fi_8979605.png",
            width: 20,
            height: 20,
          ),
        ),
        title: const Text(
          "Employee Details",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade300, height: 1),
        ),
      ),

      // ── Column: fixed header + tabs, then Expanded content ──────────────
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Static Header (avatar, name, status) ────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFFE9C4DD),
                  child: Text(
                    employee.name.substring(0, 2).toUpperCase(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        employee.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          fontFamily: "Inter",
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/Vector.png",
                            width: 18,
                            height: 18,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            employee.mobile,
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 16,
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: employee.isActive
                        ? const Color(0xFFDCFCE7)
                        : const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    employee.isActive ? "Active" : "Inactive",
                    style: TextStyle(
                      color: employee.isActive
                          ? const Color(0xFF16A34A)
                          : const Color(0xFFDC2626),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── Tab Bar (scrollable so it never overflows) ───────────────────
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                buildTab("Employee Info", 0),
                buildTab("Attendance", 1),
                buildTab("Leaves", 2),
                buildTab("Shift", 3),
              ],
            ),
          ),

          const Divider(height: 1, color: Color(0xFFE2E8F0), thickness: 1),

          // ── Tab Content fills remaining space ────────────────────────────
          Expanded(child: getTabContent()),
        ],
      ),
    );
  }

  Widget buildTab(String title, int index) {
    final isSelected = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 9),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                title,
                style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF644EE5)
                      : const Color(0xFF64748B),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  fontFamily: "Inter",
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 3,
              width: 75,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF644EE5)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getTabContent() {
    switch (selectedTab) {
      case 0:
        // Personal details is just a list — wrap in its own scroll
        return SingleChildScrollView(
          child: EmployeePersonalDetails(employeeData: widget.employeeData),
        );
      case 1:
        return const EmployeeAttendance();
      case 2:
        return const EmployeeLeaves();
      case 3:
        // Shift is also a static card — wrap in scroll
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: EmployeeShift(employeeData: widget.employeeData),
        );
      default:
        return const SizedBox();
    }
  }
}
