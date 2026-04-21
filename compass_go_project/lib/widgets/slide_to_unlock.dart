import 'package:flutter/material.dart';

class SlideToUnlock extends StatefulWidget {
  final VoidCallback onUnlock;

  const SlideToUnlock({super.key, required this.onUnlock});

  @override
  State<SlideToUnlock> createState() => _SlideToUnlockState();
}

class _SlideToUnlockState extends State<SlideToUnlock> {
  double position = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          Center(child: Text("Slide to Unlock")),

          Positioned(
            left: position,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  position += details.delta.dx;
                  position = position.clamp(0, 250);
                });
              },
              onHorizontalDragEnd: (_) {
                if (position > 200) {
                  widget.onUnlock();
                } else {
                  setState(() {
                    position = 0;
                  });
                }
              },
              child: Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
