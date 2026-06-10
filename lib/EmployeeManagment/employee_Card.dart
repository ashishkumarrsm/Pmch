import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/employee_Details.dart';

class EmployeeCard extends StatelessWidget {
  final String name;
  final String id;
  final String gender;
  final String role;
  final bool isActive;
  final String email;
  final String mobile;
  final String position;
  final String department;
  final String yearsOfService;
  final String joinDate;

  const EmployeeCard({
    super.key,
    required this.name,
    required this.id,
    required this.gender,
    required this.role,
    required this.isActive,
    required this.email,
    required this.mobile,
    required this.position,
    required this.department,
    required this.yearsOfService,
    required this.joinDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 0,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Color(0xFFE5E7EB)),
          ),
          child: InkWell(
            onTap: () {
              var employeeId = id;
              print(employeeId);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EmployeeDetails(employeeData: id),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/Doctor-3.png",
                        width: 20,
                        height: 20,
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        flex: 1,
                        child: Row(
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 12,

                                color: Color(0xFF1E293B),
                                fontFamily: "Inter",
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              " • $id • $gender",
                              style: const TextStyle(
                                color: Color(0xFF6B7280),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isActive
                              ? Color(0xFFDCFCE7)
                              : Color(0xFFFEE2E2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          isActive ? "Active" : "Inactive",
                          style: TextStyle(
                            color: isActive
                                ? Color(0xFF16A34A)
                                : Color(0xFFDC2626),
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),
                  Divider(color: Color(0xFFE5E7EB)),
                  const SizedBox(height: 12),

                  //   ! Email and Mobile
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Email Address",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,

                                    color: Color(0xFF64748B),
                                  ),
                                ),

                                const SizedBox(height: 4),
                                Text(
                                  email,
                                  style: TextStyle(
                                    color: Color(0xFF334155),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 5),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Mobile Number",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,

                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  mobile,
                                  style: TextStyle(
                                    color: Color(0xFF334155),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Position",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,

                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  position,
                                  style: TextStyle(
                                    color: Color(0xFF334155),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Department",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,

                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  department,
                                  style: TextStyle(
                                    color: Color(0xFF334155),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Years of Service:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,

                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  yearsOfService,
                                  style: TextStyle(
                                    color: Color(0xFF334155),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Join Date",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,

                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  joinDate,
                                  style: TextStyle(
                                    color: Color(0xFF334155),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
