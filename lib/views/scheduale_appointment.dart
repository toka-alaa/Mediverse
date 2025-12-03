
import 'package:flutter/material.dart';
import 'package:mediverse/view_model/appointment_detailes.dart';

import 'home_page.dart';
class SchedualeAppointment extends StatelessWidget {
  const SchedualeAppointment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Image.asset('assets/logo.png', width: 150,
                          height: 65,
                          fit: BoxFit.contain),
                      Spacer(),
                      CircleAvatar(
                        backgroundImage: AssetImage('assets/profile.png'),
                        radius: 16,
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>  HomePage()),
                      );
                    },
                    child: Row(
                      children: [
                        Image.asset('assets/icons/img_4.png',
                          width: 24,
                          height: 24,

                        ),

                        SizedBox(width: 8,),
                        Text(
                          'back',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color : Color(0xFF002D94),
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Schedule Your Follow-up \nAppointment',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color : Color(0xFF002D94),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Please confirm the details for your \n'
                        'upcoming visit',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color : Color(0xFF33597A),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10,),
                  Container(
                    padding:  EdgeInsets.all(10),
                    width: double.infinity,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Color(0xFFCDE2F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        crossAxisAlignment:  CrossAxisAlignment.start,
                        children: [
                          Text("Patient Information",
                          style: TextStyle(
                              fontFamily: 'Inter',
                              color : Color(0xFF002D94),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Divider(
                            color: Colors.white,
                            thickness: 1,
                          ),
                          SizedBox(height: 5,),
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Full Name",
                                  style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontSize: 10,
                                  ),
                                  ),
                                  Text("Ahmed Saeid eldin",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontWeight:  FontWeight.bold,
                                      fontSize: 8,
                                  ),
                                  ),
                                  SizedBox(height: 5,),
                                  Text("Patient ID",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontSize: 10,
                                    ),
                                  ),

                                  Text("PA-1234",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontWeight:  FontWeight.bold,
                                      fontSize: 8,
                                    ),
                                  ),

                                ],
                              ),
                              Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Current Status",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontSize: 10,
                                    ),
                                  ),
                                  Text("post-chmotheraphy review",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontWeight:  FontWeight.bold,
                                      fontSize: 8,
                                    ),
                                  ),
                                  SizedBox(height: 5,),
                                  Text("Suggested Doctor",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontSize: 10,
                                    ),
                                  ),

                                  Text("Dr.miller",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color : Colors.black,
                                      fontWeight:  FontWeight.bold,
                                      fontSize: 8,
                                    ),
                                  ),

                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16,),
                  Container(
                    padding:  EdgeInsets.all(8),
                    height: 70,
                    width:  double.infinity,
                    decoration: BoxDecoration(
                      borderRadius:  BorderRadius.circular(10),
                      color: Color(0xFF5593CA),
                    ),
                    child:Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("AI Recommendation",
                              style: TextStyle(
                                fontFamily: 'Inter',
                                color : Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("we suggest an appointment wiht Dr.miller on \n"
                                "October26,2025 at 10:30AM",
                              style: TextStyle(
                                fontFamily: 'Inter',
                                color : Colors.white,
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF224D7F),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 4,
                                offset: Offset(1, 6),
                              ),
                            ],
                          ),
                          child: Text(
                            "Select this slot",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )

                      ],
                    ),
                  ),
                  SizedBox(height: 16,),
                  AppointmentDetails(),
                  SizedBox(height: 10,),
            Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Color(0xFF224D7F),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 4,
                          offset: Offset(1, 6),
                        ),
                      ],
                    ),
                    child:
                        Text(
                          "Confirm Appointment",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  ),
                  Spacer(),
                  Container(
                    alignment: Alignment.center,
                    width: 155,
                    padding: EdgeInsets.symmetric(horizontal:30, vertical: 10),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 4,
                          offset: Offset(1, 6),
                        ),
                      ],
                    ),
                    child:
                        Text(
                          "Cancel",
                          style: TextStyle(
                            color: Color(0xFF224D7F),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  ),
                  ]
            ),
                  SizedBox(
                    height: 20,
                  )
                ]
            ),
          ),
        ),
      ),
    );
  }
}
