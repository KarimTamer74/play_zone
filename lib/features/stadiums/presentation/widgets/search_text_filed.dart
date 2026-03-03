// features/stadiums/presentation/widgets/search_text_filed.dart
import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';

class SearchTextFiled extends StatefulWidget {
  const SearchTextFiled({super.key, required this.onSearch});
  final Function(String) onSearch;
  @override
  State<SearchTextFiled> createState() => _SearchTextFiledState();
}

class _SearchTextFiledState extends State<SearchTextFiled> {
  late final TextEditingController controller;
  Timer? timer;
  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();

    controller.dispose();
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF1F3F4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: controller,
          onChanged: (value) {
            if (value.isEmpty) {
              FocusScope.of(context).unfocus();
            }
            if (timer?.isActive ?? false) {
              timer?.cancel();
            }
            timer = Timer(Duration(milliseconds: 300), () {
              log("Searched: $value");
              widget.onSearch(value);
            });
          },
          decoration: InputDecoration(
            hintText: 'Search stadiums...',
            hintStyle: TextStyle(color: Colors.grey[600], fontSize: 16),
            prefixIcon: Icon(Icons.search, color: Colors.grey[600], size: 22),
            suffixIcon: IconButton(
              onPressed: () {
                controller.clear();
                widget.onSearch('');
                FocusScope.of(context).unfocus();
              },
              icon: Icon(Icons.close, color: Colors.grey[600], size: 22),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }
}
