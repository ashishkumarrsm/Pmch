import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class EmployeeDocumentAttached extends StatefulWidget {
  const EmployeeDocumentAttached({super.key});

  @override
  State<EmployeeDocumentAttached> createState() =>
      _EmployeeDocumentAttachedState();
}

class _EmployeeDocumentAttachedState extends State<EmployeeDocumentAttached> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: ElevatedButton(
        onPressed: () {
          PickFiless();
        },
        child: Text("Uplode"),
      ),
    );
  }

  void PickFiless() async { 
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result == null) return;
    PlatformFile file = result.files.first;
  }
}
