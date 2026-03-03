// features/stadiums/data/models/direction_item_model.dart
import 'package:flutter/material.dart';

class DirectionItemModel {
  final IconData prefixIcon;
  final String locationName;
  final IconData suffixIcon;
  final Color textColor, prefixIconColor, suffixIconColor;
  DirectionItemModel({
    required this.prefixIcon,
    required this.locationName,
    required this.suffixIcon,
    required this.textColor,
    required this.prefixIconColor,
    required this.suffixIconColor,
  });
}