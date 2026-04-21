import 'package:flutter/material.dart';

class ProfileOptions extends StatelessWidget {
  final String text;
  final bool enabled;
  final VoidCallback? onPressed;

  const ProfileOptions({
    super.key,
    required this.text,
    this.enabled = true,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled ? onPressed : null, // Disabled if enabled=false
      style: ElevatedButton.styleFrom(
        backgroundColor: enabled ? Colors.blue : Colors.grey,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 22),
      ),
      child: Text(text),
    );
  }
}
