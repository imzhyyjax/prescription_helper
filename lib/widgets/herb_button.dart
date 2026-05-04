import 'package:flutter/material.dart';
import '../models/herb.dart';

class HerbButton extends StatelessWidget {
  final Herb herb;
  final VoidCallback onTap;

  const HerbButton({
    Key? key,
    required this.herb,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.blue.shade300,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            herb.name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
