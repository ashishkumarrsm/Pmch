import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/allEmployeeData.dart';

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

    return Padding(
      padding: const EdgeInsets.all(16),

      child: SizedBox(
        width: 398,
        child: Card(
          color: const Color(0xFFF8FAFC),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset("./assets/images/Icon.png"),

                        const SizedBox(width: 12),

                        Text(
                          "${employee.name}'s Shift",
                          style: const TextStyle(
                            fontSize: 16,
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),

                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF644EE5),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Edit Shift",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Divider(),

                const SizedBox(height: 24),

                // Shift Type
                const Text(
                  "Shift Type",
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
                ),

                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F0FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Morning",
                    style: TextStyle(
                      color: Color(0xFF644EE5),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Time
                const Text(
                  "Time",
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
                ),

                const SizedBox(height: 10),

                const Text(
                  "08:00 AM - 04:00 PM",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),

                const SizedBox(height: 30),

                // Department
                const Text(
                  "Department",
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
                ),

                const SizedBox(height: 10),

                Text(
                  employee.department,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Color(0xFF1E293B),
                  ),
                ),

                const SizedBox(height: 30),

                // Date
                const Text(
                  "Date",
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
                ),

                const SizedBox(height: 10),

                const Text(
                  "12 Mar 2026",
                  style: TextStyle(fontSize: 20, color: Color(0xFF1E293B)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
