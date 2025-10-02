import 'package:clima/screens/screen1.dart';
import 'package:clima/services/location.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Homepage extends StatefulWidget{


  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
   Getlocation();
    super.initState();
  }
  void Getlocation() async{
    Location local = Location();
     await local.Getlocation();
     print(local.latitude);
     print(local.longitude);
     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Screen1(),));


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SpinKitFadingCircle(
          itemBuilder: (BuildContext context, int index) {
            return DecoratedBox(
              decoration: BoxDecoration(
                color: index.isEven ? Colors.red : Colors.green,
              ),
            );
          },
        ) ,




      ) );
  }
}