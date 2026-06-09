import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/employee_LeaveApprovedReqRej_Data.dart';

class LeaveDetailsScreen extends StatelessWidget {
  final LeaveHistoryModel leave;

  const LeaveDetailsScreen({super.key, required this.leave});

  @override
  Widget build(BuildContext context) {
    Color statusBgColor;
    Color statusTextColor;

    switch (leave.status.toLowerCase()) {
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
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Leave Details",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Leave Type
              const Text(
                "Leave Type",
                style: TextStyle(color: Color(0xff667085), fontSize: 16),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Text(
                    leave.leaveType,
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
                      leave.status,
                      style: TextStyle(
                        color: statusTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              const Divider(),

              _buildField("Leave Category", leave.leaveName),
              _buildField("Start Date", leave.startDate),
              _buildField("End Date", leave.endDate),
              _buildField("Requested Days", leave.requestedDays),
              _buildField("Available Leave", "4.5 Days"),
              _buildField("Applied On", "10 Mar 2026"),

              const SizedBox(height: 10),

              const Text(
                "Leave Reason",
                style: TextStyle(color: Color(0xff667085), fontSize: 16),
              ),

              const SizedBox(height: 12),

              Text(
                leave.reason,
                style: const TextStyle(fontSize: 16, height: 1.6),
              ),

              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 12),

              const Text(
                "Document Attached",
                style: TextStyle(color: Color(0xff667085), fontSize: 16),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xffEAECF0)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "https://picsum.photos/200",
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "leave_document.jpg",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "2 MB",
                            style: TextStyle(color: Color(0xff667085)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// ✅ ONLY SHOW BUTTONS IF REQUESTED
              if (leave.status.toLowerCase() == "requested") ...[
                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.white,
                            isScrollControlled: true,

                            builder: (context) {
                              return DraggableScrollableSheet(
                                expand: false,

                                initialChildSize: 0.5,
                                minChildSize: 0.4,
                                maxChildSize: 0.9,
                                builder: (context, scrollController) {
                                  return SingleChildScrollView(
                                    controller: scrollController,

                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(20),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  "Reject Leave Request",
                                                  style: TextStyle(
                                                    color: Color(0xFF334155),
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Image.asset(
                                                  "./assets/images/Close Icon.png",
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        Divider(height: 1),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 20,
                                            left: 24,
                                            right: 24,
                                          ),
                                          child: Text(
                                            "Are you sure you want to reject this leave request",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16,
                                              fontFamily: "Inter",
                                              color: Color(0xFF334155),
                                            ),
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8,
                                            left: 24,
                                            right: 24,
                                          ),
                                          child: Text(
                                            "This action cannot be undone",
                                            style: TextStyle(
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 16,
                                            left: 24,
                                            right: 24,
                                          ),
                                          child: Text(
                                            "Remark",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 24,
                                            right: 24,
                                            top: 8,
                                            bottom: 20,
                                          ),
                                          child: TextField(
                                            maxLines: 3,
                                            decoration: InputDecoration(
                                              border: OutlineInputBorder(),
                                              hintText: "Enter remark",
                                            ),
                                          ),
                                        ),
                                        Divider(),

                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 24,
                                            vertical: 16,
                                          ),
                                          child: Row(
                                            children: [
                                              // Cancel Button
                                              Expanded(
                                                child: OutlinedButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },

                                                  style: OutlinedButton.styleFrom(
                                                    backgroundColor: Color(
                                                      0xFFEDE9FE,
                                                    ),
                                                    side: BorderSide.none,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          vertical: 14,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                  ),
                                                  child: Text(
                                                    "Cancel",
                                                    style: TextStyle(
                                                      color: Color(0xFF644EE5),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 12),

                                              // Reject Button
                                              Expanded(
                                                child: ElevatedButton(
                                                  onPressed: () {
                                                    // TODO: reject action
                                                  },
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Color(
                                                      0xFFDC2626,
                                                    ),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          vertical: 14,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                  ),
                                                  child: Text(
                                                    "Yes, Reject",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(50),
                          backgroundColor: Color(0xFFFEE2E2),
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Reject",
                          style: TextStyle(
                            color: Color(0xFFDC2626),
                            fontSize: 14,
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF644EE5),
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Approve",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 20),
            ],
          ),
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
        const SizedBox(height: 16),
        const Divider(),
      ],
    );
  }
}
