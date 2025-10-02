import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class Location {
  late double longitude;
  late double latitude;

  final LocationSettings locationSettings = LocationSettings(
    accuracy: LocationAccuracy.low,
    distanceFilter: 100,
  );
  Future<void> Getlocation() async{
   try {await Geolocator.requestPermission();
    Position position = await Geolocator.getCurrentPosition(locationSettings: locationSettings);
     latitude = position.latitude;
     longitude = position.longitude;
     var apikey = "65fe3c091769bbd7b4c71aee83b20013";
     var apiurl = "https://api.openweathermap.org/data/2.5/weather?lat={lat}&lon={lon}&appid={65fe3c091769bbd7b4c71aee83b20013}";
     var url = Uri.https("api.openweathermap.org","/data/2.5/weather",{'lat': '$latitude','lon': '$longitude','appid': '$apikey'});
      print(url);
      var responce = await http.get(url);
      if (responce.statusCode == 200){
        var data = jsonDecode(responce.body);
        print(data);


  }}catch(e){
    print(e);
  }
}
}