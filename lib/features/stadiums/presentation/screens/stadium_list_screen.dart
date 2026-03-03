// features/stadiums/presentation/screens/stadium_list_screen.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:play_zone/features/stadiums/data/models/stadium_model.dart';
import 'package:play_zone/features/stadiums/presentation/widgets/search_text_filed.dart';
import 'package:play_zone/features/stadiums/presentation/widgets/stadium_card_widget.dart';
import 'package:play_zone/utils/constants/app_constants.dart';
import 'package:play_zone/utils/helper/helper.dart';

class StadiumListScreen extends StatefulWidget {
  const StadiumListScreen({super.key});

  @override
  State<StadiumListScreen> createState() => _StadiumListScreenState();
}

class _StadiumListScreenState extends State<StadiumListScreen> {
  String searchedQuery = '';
  List<StadiumModel> stadiums = Helper.stadiums;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Search Bar Section
          SearchTextFiled(
            onSearch: (String value) {
              setState(() {
                searchedQuery = value;
                log("Search Query: $searchedQuery");
                stadiums = filterList(searchedQuery);
              });
            },
          ),

          // Stadium List
          Expanded(
            child: stadiums.isEmpty
                ? Center(
                    child: Text(
                      "No Satdiums Found",
                      style: TextStyle(fontSize: 28, color: Colors.grey[600]),
                    ),
                  )
                : ListView.builder(
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: StadiumCard(stadium: stadiums[index]),
                      );
                    },
                    itemCount: stadiums.length,
                  ),
          ),
        ],
      ),
    );
  }

  List<StadiumModel> filterList(String query) {
    if (query.isEmpty) {
      return Helper.stadiums;
    }
    List<StadiumModel> filterd = [];
    for (var element in stadiums) {
      if (element.name.toLowerCase().contains(query.toLowerCase())) {
        filterd.add(element);
        setState(() {});
      }
    }
    return filterd;
  }
}
