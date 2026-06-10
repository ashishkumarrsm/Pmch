import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/allEmployeeData.dart';

class EmployeePersonalDetails extends StatefulWidget {
  final String employeeData;

  const EmployeePersonalDetails({super.key, required this.employeeData});

  @override
  State<EmployeePersonalDetails> createState() =>
      _EmployeePersonalDetailsState();
}

class _EmployeePersonalDetailsState extends State<EmployeePersonalDetails> {
  @override
  Widget build(BuildContext context) {
    final employee = employees.firstWhere((e) => e.id == widget.employeeData);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Personal Details",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
              fontFamily: "Inter",
            ),
          ),

          const Divider(),

          const SizedBox(height: 16),

          /// ROW 1
          Row(
            children: [
              Expanded(
                child: detailItem(
                  "Employee Name",
                  employee.name,
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: detailItem(
                  "UID",
                  employee.id,
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// ROW 2
          Row(
            children: [
              Expanded(
                child: detailItem(
                  "Gender",
                  employee.gender,
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: detailItem(
                  "Email Address",
                  employee.email,
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// ROW 3
          Row(
            children: [
              Expanded(
                child: detailItem(
                  "Mobile Number",
                  employee.mobile,
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: detailItem(
                  "Position",
                  employee.position,
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// ROW 4
          Row(
            children: [
              Expanded(
                child: detailItem(
                  "Department",
                  employee.department,
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: detailItem(
                  "Years of Service",
                  employee.yearsOfService.toString(),
                  valueStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                    fontFamily: "Inter",
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// LAST ITEM
          detailItem(
            "Join Date",
            employee.joinDate,
            valueStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E293B),
              fontFamily: "Inter",
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 SINGLE CLEAN DETAIL WIDGET
  Widget detailItem(String label, String value, {TextStyle? valueStyle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF71717A),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style:
              valueStyle ??
              const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E293B),
              ),
        ),
      ],
    );
  }
}
