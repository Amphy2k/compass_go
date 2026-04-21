import 'package:flutter/material.dart';

class IconRegistry {
  static const Map<String, IconData> _icons = {
    "research": Icons.science,
    // Items
    "line": Icons.remove,
    "triangle": Icons.change_history,
    "square": Icons.square_outlined,
    "circle": Icons.circle_outlined,
    // Blueprints
    "download": Icons.download,
    "linearscale": Icons.linear_scale,
    "panorama": Icons.panorama,
    "acunit": Icons.ac_unit,
    "lensblur": Icons.lens_blur,
  };

  static IconData resolve(String key) {
    return _icons[key] ?? Icons.help_outline;
  }
}
