import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/dialog/dialog_route.dart';
import 'package:lilac_assignment/screens/homeScreen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  void animate(){

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.7),
      body: Column(
        children: [

Spacer(),
Center(child:  ElevatedButton(
  style: ElevatedButton.styleFrom(
    padding: EdgeInsets.symmetric(horizontal: 60,vertical: 3),
    backgroundColor: Colors.black.withOpacity(0.8),
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
  ),
    onPressed: (){
    Get.to(()=> Homescreen());
  }, child: Text('NEXT')),

),
          SizedBox(height: 20,)
        ],
      )
    );
  }
}
