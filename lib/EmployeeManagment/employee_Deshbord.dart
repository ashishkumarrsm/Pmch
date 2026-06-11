import 'package:flutter/material.dart';
import 'package:pmch/EmployeeManagment/EmployeeData/allEmployeeData.dart';
import 'package:pmch/EmployeeManagment/Employee_widgets/navbar.dart';
import 'package:pmch/EmployeeManagment/Map/main_Map_Deshbord.dart';
import 'package:pmch/EmployeeManagment/employee_Card.dart';

class employeeDashbord extends StatefulWidget {
  const employeeDashbord({super.key});

  @override
  State<employeeDashbord> createState() => _employeeDashbordState();
}

class _employeeDashbordState extends State<employeeDashbord> {
  @override
  Widget build(BuildContext context) {
    final FocusNode _focusNode = FocusNode();

    void dispose() {
      _focusNode.dispose();
      super.dispose();
    }

    return Scaffold(
      drawer: Drawer(
        child: Navbar(),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),

      appBar: AppBar(
        // automaticallyImplyLeading: false,
        backgroundColor: Colors.white,

        surfaceTintColor: Colors.white,
        title: Container(
          width: 430,
          height: 40,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MainMapDeshbord()),
                  );
                },
                child: Icon(Icons.map_sharp),
              ),
              Image.asset(
                'assets/images/PMCH Logo 2-2.png',
                width: 80,
                height: 26,
                fit: BoxFit.cover,
              ),

              //   ! Notification
              Stack(
                clipBehavior: Clip.none,
                children: [
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Popup Title"),
                            content: const Text(
                              "This is a simple popup message.",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context); // close popup
                                },
                                child: const Text("OK"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Image.asset("./assets/images/notification.png"),
                  ),

                  Positioned(
                    right: -7,
                    top: -10,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: const Center(
                        child: Text(
                          '1',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      body: Container(
        // height: 40,
        color: Colors.white,
        child: Column(
          children: [
            // ! Search by id and name
            Container(
              width: 398,
              // height: 40,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    focusNode: _focusNode,
                    style: const TextStyle(fontFamily: 'Poppins'),
                    decoration: InputDecoration(
                      hintText: "Search by name or ID...",

                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(
                          top: 10,
                          right: 14,
                          bottom: 10,
                          left: 14,
                        ),
                        child: Image.asset(
                          "assets/images/search-status.png",
                          width: 24,
                          height: 24,
                        ),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: const BorderSide(
                          color: Color(0xFFE5E7EB), // selected color
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            //   ! employee_card all employees data
            Expanded(
              child: ListView.builder(
                itemCount: employees.length + 1,
                itemBuilder: (context, index) {
                  // Last item = Buttons
                  if (index == employees.length) {
                    return Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Divider(color: Color(0xFFE2E8F0), height: 20),

                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 44,

                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFFE0DCFA,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                      child: const Text(
                                        "Upload CSV",
                                        style: TextStyle(
                                          color: Color(0xFF644EE5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 20),
                                Expanded(
                                  child: SizedBox(
                                    height: 44,

                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFF644EE5,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                      child: const Text(
                                        "Export CSV",
                                        style: TextStyle(color: Colors.white),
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
                  }

                  final employee = employees[index];

                  return EmployeeCard(
                    name: employee.name,
                    id: employee.id,
                    gender: employee.gender,
                    role: employee.role,
                    isActive: employee.isActive,
                    email: employee.email,
                    mobile: employee.mobile,
                    position: employee.position,
                    department: employee.department,
                    yearsOfService: employee.yearsOfService,
                    joinDate: employee.joinDate,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
