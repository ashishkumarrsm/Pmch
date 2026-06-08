import 'package:flutter/material.dart';

class EmployeeLeaves extends StatefulWidget {
  const EmployeeLeaves({super.key});

  @override
  State<EmployeeLeaves> createState() => _EmployeeLeavesState();
}

class _EmployeeLeavesState extends State<EmployeeLeaves> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(8.0),
      child: Text("_EmployeeLeavesState"),
    );
  }
}
