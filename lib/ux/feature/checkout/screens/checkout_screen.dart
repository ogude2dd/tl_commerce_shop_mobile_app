import 'package:flutter/material.dart';
import 'package:hello_world/ux/feature/checkout/components/note_section.dart';
import 'package:hello_world/ux/feature/checkout/components/payment_summary_section.dart';
import 'package:hello_world/ux/shared/primary_button.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ✅ Fix for keyboard overflow
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        centerTitle: false,
        automaticallyImplyLeading: true,
        title: Text(
          "Checkout",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView( // ✅ FIX ADDED HERE
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PaymentSummarySection(),

                      SizedBox(height: 16),
                      // Row for "Mobile money
                      Text(
                        "Payment Method",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 10),

                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Color(0xFFE0E0E0)),
                          color: Color(0xFFF9F9F9),
                        ),
                        child: Column(
                          children: [
                            DropdownButtonFormField(
                              initialValue: "Momo",
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                                ),
                              ),
                              items: <DropdownMenuItem<String>>[
                                DropdownMenuItem(
                                  value: "Momo",
                                  child: Text("Mobile Money"),
                                ),
                                DropdownMenuItem(
                                  value: "Telecel Cash",
                                  child: Text("Telecel"),
                                ),
                                DropdownMenuItem(
                                  value: "Airtel Tigo",
                                  child: Text("Mobile Money"),
                                ),
                              ],
                              onChanged: (value) {},
                            ),

                            SizedBox(height: 16),

                            DropdownButtonFormField(
                              initialValue: "mobile number 1",
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                                ),
                              ),
                              items: <DropdownMenuItem<String>>[
                                DropdownMenuItem(
                                  value: "mobile number 1",
                                  child: Text("0240 000 000"),
                                ),
                              ],
                              onChanged: (value) {},
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16),

                      NoteSection(),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 16,
                left: 16,
                right: 16,
              ),
              child: PrimaryButton(
                onTap: () {},
                buttonText: "Pay: GHS 58,100.00",
              ),
            ),
          ],
        ),
      ),
    );
  }
}