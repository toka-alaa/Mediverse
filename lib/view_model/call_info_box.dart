

import 'package:flutter/material.dart';

import 'info_box.dart';

class CallInfoBox extends StatelessWidget {
  const CallInfoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: [
        Row (
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InfoBox(
              path: 'assets/icons/name.png',
              title: 'Full Name',
              content: 'Ahmed saeid\neldin',
            ),
            InfoBox(
              path :'assets/icons/id.png',
              title: 'National id',
              content: '30502459874125',
            ),
            InfoBox(
              path : 'assets/icons/phone.png',
              title: 'Phone number',
              content: '01247891125',
            ),
            InfoBox(
              path : 'assets/icons/gender.png',
              title: 'Age&Gender',
              content: '50/Female',
            ),
            InfoBox(
              path : 'assets/icons/date.png',
              title: 'Date of birth',
              content: 'Ahmed saeid\neldin',
            )
          ],
        ),
        SizedBox(height: 6,),
        Row (
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InfoBox(
              path: 'assets/icons/patient.png',
              title: 'Patient id',
              content: 'PA-1234',
            ),
            InfoBox(
              path:'assets/icons/blood.png',
              title: 'Blood type',
              content: 'O+',
            ),
            InfoBox(
              path : 'assets/icons/weight.png',
              title: 'Height&Weight',
              content: '165/80',
            ),
            InfoBox(
              path : 'assets/icons/img.png',
              title: 'Chronic Diseases',
              content: 'Hypertension',
            ),
            InfoBox(
              path : 'assets/icons/img_2.png',
              title: 'Allergies',
              content: 'Penicillin',
            )
          ],
        ),
      ],
    );
  }
}
