// (1) Import Flutter
import 'package:flutter/material.dart';

// (2) Stateless widget
class PendingTransactionStatus extends StatelessWidget {
  // (3) Constructor
  const PendingTransactionStatus({super.key});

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
                  'assets/transaction_status_icons/Frame 166_pending.png',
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
              "Pending",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            // (16) Spacing
            const SizedBox(height: 10),

            // (17) Description
            const Text(
              "You should receive a confirmation prompt on your device now. "
              "Approve the payment request to complete the transaction "
              "and check the status again",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            // (18) Push button to bottom
            const Spacer(),

            // (19) Button container
            SizedBox(
              width: double.infinity,
              height: 55,

              // (20) Button
              child: ElevatedButton(
                onPressed: () {},

                // (21) Button style
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF2976E3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),

                // (22) Button text
                child: const Text(
                  "Checkout",
                  style: TextStyle(fontSize: 16, color: Color(0xFFFFFFFF)),
                ),
              ),
            ),

            // (23) Bottom spacing
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
