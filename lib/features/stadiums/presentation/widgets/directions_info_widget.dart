// features/stadiums/presentation/widgets/directions_info_widget.dart
import 'package:flutter/material.dart';
import 'package:play_zone/features/stadiums/data/models/direction_item_model.dart';

class DirectionsInfoWidget extends StatelessWidget {
  const DirectionsInfoWidget({super.key, required this.stadiumName});
  final String stadiumName;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          spacing: 12,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLocationItem(
              model: DirectionItemModel(
                prefixIcon: Icons.location_on,
                locationName: 'Your Location',
                suffixIcon: Icons.menu,
                textColor: Colors.blue,
                prefixIconColor: Colors.blueAccent,
                suffixIconColor: Colors.grey,
              ),
            ),
            Divider(
              color: Colors.grey[300],
              height: 1,
              thickness: 2,
              indent: 20,
              endIndent: 20,
            ),
            _buildLocationItem(
              model: DirectionItemModel(
                prefixIcon: Icons.location_on,
                locationName: stadiumName,
                suffixIcon: Icons.directions,
                textColor: Colors.black,
                prefixIconColor: Colors.redAccent,
                suffixIconColor: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row _buildLocationItem({required DirectionItemModel model}) {
    return Row(
      children: [
        Icon(model.prefixIcon, color: model.prefixIconColor, size: 20),
        const SizedBox(width: 8),
        Text(
          model.locationName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: model.textColor,
          ),
        ),
        Spacer(),
        Icon(model.suffixIcon, color: model.suffixIconColor, size: 20),
      ],
    );
  }
}
