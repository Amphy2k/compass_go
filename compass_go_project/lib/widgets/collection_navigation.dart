import 'package:flutter/material.dart';

class CollectionNavigation extends StatelessWidget {
  final VoidCallback onLeft;
  final VoidCallback onRight;
  final VoidCallback onHome;

  const CollectionNavigation({
    super.key,
    required this.onLeft,
    required this.onRight,
    required this.onHome,
  });

  Widget _navButton({required IconData icon, required VoidCallback onPressed}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: IconButton(
        icon: Icon(icon, size: 50, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: 60, // 🔥 pushes it off the bottom edge
        top: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _navButton(icon: Icons.arrow_left, onPressed: onLeft),
          _navButton(icon: Icons.home, onPressed: onHome),
          _navButton(icon: Icons.arrow_right, onPressed: onRight),
        ],
      ),
    );
  }
}
