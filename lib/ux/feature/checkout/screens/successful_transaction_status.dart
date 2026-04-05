// (1) Import Flutter
import 'package:flutter/material.dart';

// (2) Stateless widget
class SuccessfulTransactionStatus extends StatelessWidget {
  // (3) Constructor
  const SuccessfulTransactionStatus({super.key});

  // (4) Build method
  @override
  Widget build(BuildContext context) {
    // (5) Scaffold structure
    return Scaffold(
      backgroundColor: Colors.white,

      // (6) AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        // (7) ✅ FIX → Move title to LEFT
        centerTitle: false,

        // (8) Title text
        title: const Text(
          "Transaction Status",
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
      ),

      // (9) Body padding
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        // (10) Main column
        child: Column(
          children: [
            // (11) Push content to center
            const Spacer(),

            // =========================
            // (12) IMAGE CIRCLE (FIXED)
            // =========================
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Color(0xFFFFF7E0),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(
                  'assets/transaction_status_icons/Frame 168_successful.png',
                  // (13) your image
                  height: 100,
                  width: 100,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // (14) Spacing
            const SizedBox(height: 16),

            // (15) Status text
            const Text(
              "Successful",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            // (16) Spacing
            const SizedBox(height: 10),

            // (17) Description
            const Text(
              "Payment completed successfully. Your order will be delivered to you soon"
                  "\n \n Thank you for your order! ",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            // (18) Push button to bottom
            const Spacer(),

            // (19) Button container
            // =========================
            // (16) TWO BUTTONS ROW
            // =========================
            Row(
              children: [
                // (17) DONE BUTTON
                Expanded(
                  child: SizedBox(
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},

                      // (18) Style
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFF2976E3),
                        alignment: Alignment.center,
                        padding: EdgeInsets.zero, // optional fix
                        side: const BorderSide(color: Color(0xFF2976E3)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),

                      // (19) Text
                      child: const Text(
                        "Done",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ),

                // (20) Space between buttons
                const SizedBox(width: 12),

                // (21) VIEW RECEIPT BUTTON
                Expanded(
                  child: SizedBox(
                    height: 55,
                    child: OutlinedButton(
                      onPressed: () {},

                      // (22) Style
                      style: OutlinedButton.styleFrom(
                        alignment: Alignment.center,
                        padding: EdgeInsets.zero, // optional fix
                        side: const BorderSide(color: Color(0xFF2976E3)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),

                      // (23) Text
                      child: const Text(
                        "View Receipt",
                        style: TextStyle(
                          color: Color(0xFF2976E3),
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),


            // (23) Bottom spacing
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
