import 'package:flutter/material.dart';

/// This is an custom app bar action for displaying icons at the top right
/// side of an app bar in this app
class AppBarAction extends StatelessWidget {
  const AppBarAction({
    super.key,
    required this.icon,
    this.itemCount,
    required this.onTap,
  });

  final Widget icon;
  final int? itemCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 40,
        height: 40,
        child: Stack(
          children: [
            Positioned.fill(
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xFFF8F8F8),
                  ),
                  child: icon,
                ),
              ),
            ),

            Visibility(
              visible: itemCount != null,
              child: Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: Text(
                      "${itemCount ?? 0}",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
