import 'package:flutter/material.dart';

Color getVaultColor(String type) {
  switch (type) {
    case "rare":
      return Colors.red;
    case "common":
    default:
      return Colors.blue;
  }
}
