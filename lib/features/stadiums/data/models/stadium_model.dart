// features/stadiums/data/models/stadium_model.dart
import 'package:google_maps_flutter/google_maps_flutter.dart';

class StadiumModel {
  final String name;
  final String location;
  final double rating;
  final String distance;
  final String image;
  final LatLng latLng;

 const StadiumModel({
    required this.name,
    required this.location,
    required this.rating,
    required this.distance,
    required this.image,
    required this.latLng
  });
}
