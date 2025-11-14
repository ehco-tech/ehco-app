import 'package:flutter/material.dart';

class InterestTag extends StatelessWidget {
  final String label;

  const InterestTag({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "#$label",
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
    );
  }
}
