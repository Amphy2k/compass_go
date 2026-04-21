import 'package:flutter/material.dart';

class PrintButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool enabled;

  const PrintButton({super.key, required this.onPressed, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 60,
      right: 20,
      child: Container(
        decoration: BoxDecoration(
          color: enabled ? Colors.indigo : Colors.grey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: IconButton(
          icon: const Icon(Icons.print, size: 50, color: Colors.white),
          onPressed: enabled ? onPressed : null,
        ),
      ),
    );
  }
}
