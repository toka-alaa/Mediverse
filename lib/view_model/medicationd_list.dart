
import 'package:flutter/material.dart';


class Cont_Mid_List extends StatelessWidget {
  const Cont_Mid_List({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: double.infinity,
        height: 435,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              spreadRadius: 0,
              blurRadius: 10,
              offset: Offset(0, 8),
            ),
          ],

          color: Color(0xFFCDE2F5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          spacing: 16,
          children: [
            SizedBox(height: 30,),
            MidicationdList(
              medicationName: 'Amlodipine',
              medicationDosage: '5 mg',
              medicationFrequency: 'for blood pressure',
              medicationDuration: 'once daily',
              medicationStartDate: 'sept 10,2025',),
            MidicationdList(
              medicationName: 'Meformin',
              medicationDosage: '500 mg',
              medicationFrequency: 'take after meals',
              medicationDuration: 'Twice daily',
              medicationStartDate: 'sept 12,2025',
            ),
            MidicationdList(
              medicationName: 'Omperazol',
              medicationDosage: '20 mg',
              medicationFrequency: 'once daily',
              medicationDuration: 'Twice daily',
              medicationStartDate: 'sept 15,2025',
            ),
            MidicationdList(
              medicationName: 'paracetamol',
              medicationDosage: '500 mg',
              medicationFrequency: '',
              medicationDuration: 'As needed',
              medicationStartDate: '',
            ),
            Image.asset('assets/icons/arrow.png',
              width: 35,
              height: 35,)
          ],
        )
    );
  }
}


class MidicationdList extends StatelessWidget {
  final String medicationName;
  final String medicationDosage;
  final String medicationFrequency;
  final String medicationDuration;
  final String medicationStartDate;

  const MidicationdList({super.key, required this.medicationName, required this.medicationDosage, required this.medicationFrequency, required this.medicationDuration, required this.medicationStartDate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
        color: Color(0xFF92C0E9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                       medicationName,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color : Color(0xFF000000),
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      ' $medicationDosage',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color : Color(0xFF002D94),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Text(
                  medicationDuration,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF002D94),
                    fontSize: 12,
                  ),
                ),
                Text(
                  medicationFrequency,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF002D94),
                    fontSize: 12,
                  ),
                ),
              ]
          ),
          Spacer(),
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Start Date',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF000000),
                    fontSize: 12,
                  ),
                ),
                Text(
                  medicationStartDate,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color : Color(0xFF002D94),
                    fontSize: 12,
                  ),
                ),
              ]
          )
        ],
      ),
    );
  }
}
