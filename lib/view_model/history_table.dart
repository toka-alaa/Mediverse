
import 'package:flutter/material.dart';

class HistoryTable extends StatelessWidget {
  const HistoryTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xFFCDE2F5),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(
            const Color(0xFF7DB4E5),
          ),
          headingTextStyle: const TextStyle(
            color: Colors.white,
          ),
          dataRowColor: WidgetStateProperty.resolveWith<Color?>(
                (states) => states.contains(WidgetState.hovered)
                ? const Color(0xffeef5ff)
                : null,
          ),
          columns: const [
            DataColumn(label: Text("Date")),
            DataColumn(label: Text("Department")),
            DataColumn(label: Text("Doctor")),
            DataColumn(label: Text("Diagnosis")),
            DataColumn(label: Text("Treatment")),
            DataColumn(label: Text("Prescription")),
          ],
          rows: [
            _buildRow(
              date: "oct 15. 2025",
              dept: "oncology",
              doctor: "Dr.Saad Tamer",
              diag: "Follow-up",
              treat: "Chemotherapy",
            ),
            _buildRow(
              date: "sept 15. 2025",
              dept: "Radiology",
              doctor: "Dr.Eman Salama",
              diag: "Pet-scan",
              treat: "Imaging",
            ),
            _buildRow(
              date: "sept 15. 2025",
              dept: "oncology",
              doctor: "Dr.Doha Alrefaey",
              diag: "Initial consult",
              treat: "Biopsy Review",
            ),
          ],
        ),
      ),
    );
  }
}

DataRow _buildRow({
  required String date,
  required String dept,
  required String doctor,
  required String diag,
  required String treat,
}) {
  return DataRow(
    cells: [
      DataCell(Text(date)),
      DataCell(Text(dept)),
      DataCell(Text(doctor)),
      DataCell(Text(diag)),
      DataCell(Text(treat)),
      DataCell(
        Text(
          "View",
          style: TextStyle(
            color: Color(0xff002D94),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  );
}