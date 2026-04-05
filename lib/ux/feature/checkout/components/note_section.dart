import 'package:flutter/material.dart';

class NoteSection extends StatelessWidget {
  const NoteSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //
        Text(
          "Note (Optional)",
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),

        //
        SizedBox(height: 2),

        TextFormField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: "Leave a note for the store to be attached to your order",
            filled: true,
            fillColor: Color(0xFFF8F8F8),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.blue),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Color(0xFFD8D8DD)),
            ),
            hintStyle: TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}
