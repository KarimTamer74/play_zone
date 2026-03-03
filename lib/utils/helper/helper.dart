// utils/helper/helper.dart
import 'package:play_zone/features/stadiums/data/models/stadium_model.dart';
import 'package:play_zone/utils/constants/app_constants.dart';

class Helper {
  static const List<StadiumModel> stadiums = [
    StadiumModel(
      name: 'Emirates Stadium',
      location: 'Holloway, London',
      rating: 4.8,
      distance: '2.3 km away',
      image:
          'https://images.unsplash.com/photo-1563580853176-38535245e8b6?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZW1pcmF0ZXMlMjBzdGFkaXVtfGVufDB8fDB8fHww',
      latLng: AppConstants.emiratesStadiumLatLng,
    ),
    StadiumModel(
      name: 'Wembley Stadium',
      location: 'Wembley, London',
      rating: 4.9,
      distance: '5.7 km away',
      image:
          'https://images.unsplash.com/photo-1626079205122-5d98823829c7?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8V2VtYmxleSUyMHN0YWRpdW18ZW58MHx8MHx8fDA%3D',
      latLng: AppConstants.wembleyStadiumLatLng,
    ),
    StadiumModel(
      name: 'Stamford Bridge',
      location: 'Fulham, London',
      rating: 4.7,
      distance: '8.1 km away',
      image:
          'https://images.unsplash.com/photo-1736411049958-fb4f806c0419?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8U3RhbWZvcmQlMjBicmlkZ2UlMjBzdGFkaXVtfGVufDB8fDB8fHww',
      latLng: AppConstants.stamfordBridgeLatLng,
    ),
    StadiumModel(
      name: 'Tottenham Hotspur Stadium',
      location: 'Tottenham, London',
      rating: 4.9,
      distance: '4.2 km away',
      image:
          'https://images.unsplash.com/photo-1699299163858-2b0cedb71115?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8VG90dGVuaGFtJTIwc3RhZGl1bXxlbnwwfHwwfHx8MA%3D%3D',
      latLng: AppConstants.tottenhamHotspurLatLng,
    ),
    StadiumModel(
      name: 'London Stadium',
      location: 'Stratford, London',
      rating: 4.4,
      distance: '86.8 km away',
      image:
          'https://images.unsplash.com/photo-1647782254748-98e9fc851075?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8TG9uZG9uJTIwc3RhZGl1bXxlbnwwfHwwfHx8MA%3D%3D',
      latLng: AppConstants.londonStadiumLatLng,
    ),
    StadiumModel(
      name: 'ملعب النجوم',
      location: 'العجيزي، طنطا',
      rating: 4.6,
      distance: '1.8 km away',
      image:
          'https://images.unsplash.com/photo-1556056504-5c7696c4c28d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fHN0YWRpdW18ZW58MHx8MHx8fDA%3D',
      latLng: AppConstants.nagoomStadiumLatLng,
    ),
  ];
}
