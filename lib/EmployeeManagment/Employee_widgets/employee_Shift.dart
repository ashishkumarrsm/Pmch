import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/allEmployeeData.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/employee_EditShift.dart';

class EmployeeShift extends StatefulWidget {
  final String employeeData;

  const EmployeeShift({super.key, required this.employeeData});

  @override
  State<EmployeeShift> createState() => _EmployeeShiftState();
}

class _EmployeeShiftState extends State<EmployeeShift> {
  @override
  Widget build(BuildContext context) {
    final employee = employees.firstWhere((e) => e.id == widget.employeeData);

    final size = MediaQuery.of(context).size;
    final width = size.width;

    final isTablet = width > 600;

    final titleSize = isTablet ? 20.0 : 16.0;
    final subTitleSize = isTablet ? 18.0 : 14.0;
    final headingSize = isTablet ? 34.0 : 28.0;

    return Padding(
      padding: EdgeInsets.all(width * 0.001),
      child: Card(
        color: const Color(0xFFF8FAFC),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        child: Padding(
          padding: EdgeInsets.all(width * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                children: [
                  /// LEFT SIDE (ICON + TEXT)
                  Expanded(
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/Icon.png",
                          width: 24,
                          height: 24,
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            "${employee.name}'s Shift",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: titleSize,
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// RIGHT SIDE (BUTTON)
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EmployeeEditshift(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF644EE5),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Edit Shift",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 20),

              /// SHIFT TYPE
              Text(
                "Shift Type",
                style: TextStyle(
                  color: const Color(0xFF64748B),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: "Inter",
                ),
              ),
              const SizedBox(height: 8),

              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F3FF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "Morning",
                  style: TextStyle(
                    color: Color(0xFF644EE5),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// TIME
              Text(
                "Time",
                style: TextStyle(
                  color: const Color(0xFF64748B),
                  fontSize: 14,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                "08:00 AM - 04:00 PM",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                  fontFamily: "Inter",
                ),
              ),

              const SizedBox(height: 20),

              /// DEPARTMENT
              Text(
                "Department",
                style: TextStyle(
                  color: const Color(0xFF64748B),
                  fontSize: 14,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                employee.department,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1E293B),
                  fontFamily: "Inter",
                ),
              ),

              const SizedBox(height: 20),

              /// DATE
              Text(
                "Date",
                style: TextStyle(
                  color: const Color(0xFF64748B),
                  fontSize: 14,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                "12 Mar 2026",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1E293B),
                  fontFamily: "Inter",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
