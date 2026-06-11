import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/employee_LeaveApprovedReqRej_Data.dart';

class LeaveDetailsScreen extends StatefulWidget {
  final LeaveHistoryModel leave;
  const LeaveDetailsScreen({super.key, required this.leave});

  @override
  State<LeaveDetailsScreen> createState() => _LeaveDetailsScreenState();
}

class _LeaveDetailsScreenState extends State<LeaveDetailsScreen> {
  PlatformFile? file;
  FilePickerResult? result;

  @override
  Widget build(BuildContext context) {
    Color statusBgColor;
    Color statusTextColor;

    switch (widget.leave.status.toLowerCase()) {
      case "approved":
        statusBgColor = const Color(0xFFE7F6EC);
        statusTextColor = const Color(0xFF12B76A);
        break;
      case "rejected":
        statusBgColor = const Color(0xFFFEE4E2);
        statusTextColor = const Color(0xFFF04438);
        break;
      default:
        statusBgColor = const Color(0xFFFEF0C7);
        statusTextColor = const Color(0xFFD18B00);
    }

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
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        title: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Leave Details",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Leave Type",
                    style: TextStyle(color: Color(0xff667085), fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        widget.leave.leaveType,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: statusBgColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          widget.leave.status,
                          style: TextStyle(
                            color: statusTextColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildField("Leave Category", widget.leave.leaveName),
                  _buildField("Start Date", widget.leave.startDate),
                  _buildField("End Date", widget.leave.endDate),
                  _buildField("Requested Days", widget.leave.requestedDays),
                  _buildField("Available Leave", widget.leave.availableleave),
                  _buildField("Applied On", widget.leave.appliedon),
                  _buildField("leave Reason", widget.leave.reason),
                  const SizedBox(height: 20),
                  const Text(
                    "Document Attached",
                    style: TextStyle(color: Color(0xff667085), fontSize: 16),
                  ),
                  const SizedBox(height: 12),

                  // ✅ FIXED: tap to pick, safe null check on file
                  InkWell(
                    onTap: () async => await pickFiles(),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xffEAECF0)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          // ✅ FIXED: null-safe image preview
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: file?.path != null
                                ? Image.file(
                                    File(file!.path!),
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF3F4F6),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.image_outlined,
                                      color: Colors.grey,
                                    ),
                                  ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  file?.name ?? "No file selected",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                if (file != null)
                                  Text(
                                    "${(file!.size / 1024).toStringAsFixed(1)} KB",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(),

            (widget.leave.status.toLowerCase() != "requested")
                ? Container(child: Text(""))
                : Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: <Widget>[
                        Expanded(
                          flex: 1,

                          child: ElevatedButton(
                            onPressed: () {
                              showModalBottomSheet(
                                backgroundColor: Colors.white,
                                context: context,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20),
                                  ),
                                ),
                                builder: (context) {
                                  return SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: Container(
                                      padding: const EdgeInsets.all(20),
                                      // height: 250,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                "Reject Leave Request",
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontFamily: "Inter",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Image.asset(
                                                  "assets/images/Close Icon.png",
                                                ),
                                              ),
                                            ],
                                          ),
                                          Divider(),
                                          const SizedBox(height: 16),
                                          const Text(
                                            "Are you sure you want to reject this leave request",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontFamily: "Inter",
                                              fontSize: 16,
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            "This action cannot be undone",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontFamily: "Inter",
                                              fontSize: 14,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),

                                          SizedBox(height: 16),
                                          Text(
                                            "Remark",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontFamily: "Inter",
                                              fontSize: 16,
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          TextField(
                                            minLines: 5,
                                            maxLines: 5,
                                            decoration: InputDecoration(
                                              hintText: "Enter remark",
                                              hintStyle: TextStyle(
                                                color: Color(0xFF9CA3AF),
                                              ),
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                  color: Color(0xFF9CA3AF),
                                                ),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                  color: Color(0xFF9CA3AF),
                                                  width: 1,
                                                ),
                                              ),

                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                  color: Color(
                                                    0xFF9CA3AF,
                                                  ), // Purple when focused
                                                  width: 2,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 24),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  style: ElevatedButton.styleFrom(
                                                    elevation: 0,
                                                    backgroundColor:
                                                        const Color(
                                                          0xFFEDE9FE,
                                                        ), // button background
                                                    foregroundColor: Color(
                                                      0xFF644EE5,
                                                    ), // text color

                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ), // border radius
                                                    ),
                                                  ),
                                                  child: const Text("Cancel"),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  style: ElevatedButton.styleFrom(
                                                    elevation: 0,
                                                    backgroundColor:
                                                        const Color(
                                                          0xFFDC2626,
                                                        ), // button background
                                                    foregroundColor: Colors
                                                        .white, // text color

                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ), // border radius
                                                      side: const BorderSide(
                                                        color: Color(
                                                          0xFFB91C1C,
                                                        ), // border color
                                                        width:
                                                            2, // border width
                                                      ),
                                                    ),
                                                  ),
                                                  child: const Text(
                                                    "Yes, Reject",
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: const Color(0xFFFEE2E2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Reject",
                              style: TextStyle(color: Color(0xFFDC2626)),
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: Color(0xFF644EE5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Approve",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Text(
          title,
          style: const TextStyle(color: Color(0xff667085), fontSize: 16),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        const Divider(),
      ],
    );
  }

  // ✅ FIXED: bottom sheet with gallery + camera + permission handling
  Future<void> pickFiles() async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () async {
                Navigator.pop(context);
                try {
                  result = await FilePicker.platform.pickFiles(
                    type: FileType.image,
                  ); // ✅ FIXED: .platform added
                  if (result == null) return;
                  setState(() {
                    file = result!.files.first;
                  });
                } catch (e) {
                  _showErrorSnackbar(
                    "Gallery access failed. Please allow permission.",
                  );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () async {
                Navigator.pop(context);
                await _pickFromCamera();
              },
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Camera with full permission handling
  Future<void> _pickFromCamera() async {
    try {
      final status = await Permission.camera.status;

      if (status.isDenied) {
        final requested = await Permission.camera.request();
        if (requested.isDenied) {
          _showErrorSnackbar("Camera permission denied.");
          return;
        }
      }

      if (status.isPermanentlyDenied) {
        _showPermissionDialog();
        return;
      }

      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.camera,
      );
      if (pickedFile == null) return;

      // ✅ FIXED: setState is NOT async — get size before setState
      final fileSize = await pickedFile.length();
      setState(() {
        file = PlatformFile(
          name: pickedFile.name,
          size: fileSize,
          path: pickedFile.path,
        );
      });
    } catch (e) {
      _showErrorSnackbar("Camera not available on this device.");
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Camera Permission"),
        content: const Text(
          "Camera access is permanently denied. Please enable it from app settings.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text(
              "Open Settings",
              style: GoogleFonts.inter(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
