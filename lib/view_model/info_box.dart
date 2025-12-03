
import 'package:flutter/material.dart';

class InfoBox extends StatelessWidget {
  final String path ;
  final String title ;
  final String content ;
  const InfoBox({super.key,
    required this.title,
    required this.content, required this.path,});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 65,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xFF5593CA),
        borderRadius: BorderRadius.circular(5),

      ),
      child: Column(
        spacing: 3,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Image.asset (path,
              width: 10,
         height: 10,
         ),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Inter',
              color : Colors.white,
              fontSize: 6,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            content,
            style: TextStyle(
              fontFamily: 'Inter',
              color : Color(0xFFE0E0E0),
              fontSize: 6,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
