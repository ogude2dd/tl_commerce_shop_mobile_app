import 'package:flutter/material.dart';

class PaymentSummarySection extends StatelessWidget {
  const PaymentSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Payment Summary",
          textAlign: TextAlign.start,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),

        SizedBox(height: 10),

        //
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFF8F8F8),
            border: Border.all(color: Color(0xFFF2F2F4)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Subtotal"), Text("GHS 58,000.00")],
              ),

              //
              SizedBox(height: 12),

              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("Discount"), Text("GHS 0.00")]),

              //
              SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Delivery Fee"), Text("GHS 0.00")],
              ),

              //
              SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Service Fee"), Text("GHS 100.00")],
              ),

              //
              SizedBox(height: 12),

              Divider(color: Color(0xFFD2D2D8)),

              SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),

                  Text(
                    "GHS 58,000.00",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
