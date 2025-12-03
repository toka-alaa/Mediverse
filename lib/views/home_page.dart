
import 'package:flutter/material.dart';
import 'package:mediverse/view_model/buttons.dart';
import 'package:mediverse/views/scheduale_appointment.dart';

import '../view_model/call_info_box.dart';
import '../view_model/history_table.dart';
import '../view_model/medicationd_list.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEFF6FC),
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
                Text(
                  'Welcome back Ahmed',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF002D94),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Here’s your medical summary and \n'
                      'treatment history.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF33597A),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10,),
                CallInfoBox(),
                SizedBox(height: 6,),
                Text(
                  'Ai Insights',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF00277E),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Image.asset('assets/ai.jpg',
                    width : 30 , height: 20,),
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     spacing: 4,
                      children: [
                        Text( 'Last visit was 30 days ago',
                            style: TextStyle(
                                color: Colors.black,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.bold,
                                fontSize: 10
                            )
                        ),
                        Text( 'Cosider scheduling a follow-up with\n'
                            'Dr.Miller',
                            style: TextStyle(
                                color: Colors.black,
                                fontFamily: 'Inter',
                                fontSize: 10,
                        ),
                        ),
                      ]),
                    SizedBox(width: 10,
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>  SchedualeAppointment()),
                        );
                      },
                      child: Text('Schedual Now',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          color : Color(0xFF002D94),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
            SizedBox(height: 16,),
                Text(
                  'Current Medicationd',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF00277E),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
               Cont_Mid_List(),
              SizedBox(height: 16),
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
                        Text("Reports & Scans",
                        style: TextStyle(
                            fontFamily: 'Inter',
                            color : Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("All Summary: Your blood pressure has been \n"
                            "stable for the last 3 monyhs.",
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
                        "View All Reports",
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
                SizedBox(height: 8,),
                Text(
                  'Treatmeant History',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF00277E),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                 HistoryTable(),
                SizedBox(height: 16,),
                Buttons(),

                SizedBox(height: 20,),
              ]
            ),
          ),
        ),
      ),
    );
  }
}
