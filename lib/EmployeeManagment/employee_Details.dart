import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/allEmployeeData.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_Attendance.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_Leaves.dart';
// import 'package:pmch/EmployeeManagment/Employee_widgets/employee_Leaves_Shift.dart';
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

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("Employee Details"),
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: const Color(0xFFE9C4DD),
                    child: Text(
                      employee.name.substring(0, 2).toUpperCase(),
                      style: const TextStyle(
                        fontSize: 28,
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
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),

                        const SizedBox(height: 6),

                        Row(
                          children: [
                            const Icon(
                              Icons.phone_outlined,
                              size: 18,
                              color: Color(0xFF64748B),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              employee.mobile,
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 16,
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

              const SizedBox(height: 30),

              // Tabs
              Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        buildTab("Employee Info", 0),
                        buildTab("Attendance", 1),
                        buildTab("Leaves", 2),
                        buildTab("Shift", 3),
                      ],
                    ),
                  ),

                  // 🔥 Divider under tabs
                  const Divider(
                    height: 1,
                    color: Color(0xFFE2E8F0),
                    thickness: 1,
                  ),
                ],
              ),

              // const SizedBox(height: 20),
              const SizedBox(height: 15),
              Container(child: getTabContent()),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTab(String title, int index) {
    bool isSelected = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                color: isSelected
                    ? const Color(0xFF644EE5)
                    : const Color(0xFF64748B),
                fontWeight: FontWeight.w600,
                fontSize: 16,
                fontFamily: "Inter",
              ),
            ),

            const SizedBox(height: 8),

            // Bottom Border
            Container(
              height: 3,
              width: 116,
              alignment: Alignment.centerLeft,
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
        return EmployeePersonalDetails(employeeData: widget.employeeData);

      case 1:
        return EmployeeAttendance();

      case 2:
        return EmployeeLeaves();

      case 3:
        return EmployeeShift(employeeData: widget.employeeData);

      default:
        return Container();
    }
  }
}
