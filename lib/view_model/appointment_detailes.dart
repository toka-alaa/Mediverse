import 'package:flutter/material.dart';

class AppointmentDetails extends StatelessWidget {
  const AppointmentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 310,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xffd9e9fb),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text("Appointment Details",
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



          Row(
            children: [
              Expanded(
                child: _buildLabelAndDropdown(
                  label: "select Department",
                  value: "Oncology",
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _buildLabelAndDropdown(
                  label: "select Doctor",
                  value: "Dr. miller",
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _buildLabelAndDropdown(
                  label: "Perreferd Date",
                  value: "11/11/2025",
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _buildLabelAndDropdown(
                  label: "Perreferd Time",
                  value: "11:00 AM",
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            "Reason for Visit (Optional)",
            style: TextStyle(fontSize: 14),
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            height: 55,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const TextField(
              maxLines: 4,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Briefly describe the reason for visit…",
                hintStyle:  TextStyle(
                fontSize: 10)
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabelAndDropdown({
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12)),
        const SizedBox(height: 8),

        Container(
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 3,
                offset: Offset(0, 1),
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value),
              const Icon(Icons.keyboard_arrow_down),
            ],
          ),
        ),
      ],
    );
  }
}
