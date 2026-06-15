import 'package:flutter/material.dart';

class RobotWidget extends StatelessWidget {
  final bool isHappy;

  const RobotWidget({
    super.key,
    required this.isHappy,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut, // 👈 Add this
      scale: isHappy ? 1.15 : 1.0,
      child: AnimatedRotation(
        duration: const Duration(milliseconds: 500),
        turns: isHappy ? 0.02 : 0.0, // 👈 Slight happy tilt
        child: Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                blurRadius: 12,
                color: Colors.black12,
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              isHappy
                  ? "assets/images/robot_happy.png"
                  : "assets/images/robot_normal.png",
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) {
                return Icon(
                  Icons.smart_toy,
                  size: 80,
                  color: isHappy ? Colors.green : Colors.deepPurple,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}