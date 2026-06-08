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
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),

          const Divider(),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(child: detailItem("Employee Name", employee.name)),
              Expanded(child: detailItem("UID", employee.id)),
            ],
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              Expanded(child: detailItem("Gender", employee.gender)),
              Expanded(child: detailItem("Email Address", employee.email)),
            ],
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              Expanded(child: detailItem("Mobile Number", employee.mobile)),
              Expanded(child: detailItem("Position", employee.position)),
            ],
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              Expanded(child: detailItem("Department", employee.department)),
              Expanded(
                child: detailItem("Years of Service", employee.yearsOfService),
              ),
            ],
          ),

          const SizedBox(height: 25),

          detailItem("Join Date", employee.joinDate),
        ],
      ),
    );
  }

  Widget detailItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E293B),
          ),
        ),
      ],
    );
  }
}
