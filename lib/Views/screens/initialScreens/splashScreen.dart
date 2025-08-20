import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Constants/images.dart';
import 'package:pammeal/Views/screens/homeScreens/allOrderPage.dart';
import 'package:pammeal/Views/screens/homeScreens/homePage.dart';
import 'package:pammeal/Views/screens/homeScreens/sharedPrefrences.dart';
import 'package:pammeal/Views/screens/homeScreens/tokenGenerate.dart';
import 'package:pammeal/Constants/globals.dart' as globals;
import 'package:pammeal/appprovider/appProvider.dart';
import 'package:pammeal/service/global.dart' as globals;

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String? tokenValue;
  @override
  void initState() {
    super.initState();
    callinitial();
  }

  getResturentStatus() async {
    bool? result =
        await Sharedpref().getResturentStatus(Sharedpref().resturentStatusKey);
    print('get status value from shared pref: ' + result.toString());
    if (result != null) {
      if (result) {
        print('true ::' + result.toString());
        globals.resOpenStatus = true;
        print('change value ::' + globals.resOpenStatus.toString());

        setState(() {});
      } else {
        print('false ::' + result.toString());
        globals.resOpenStatus = false;
        print('change value ::' + globals.resOpenStatus.toString());

        setState(() {});
      }
      if (mounted) {
        setState(() {});
      }
    }
  }

  getResturantData() async {
    tokenValue = await Sharedpref().getToken();
    log("0000000000: " + tokenValue.toString());
    if (tokenValue != '') {
      globals.reqToken = tokenValue!;
      log("0000000000: " + globals.reqToken.toString());
      getStuckOrders();
      setState(() {});
    }

    setState(() {});
  }

  var stuckOrders;
  getStuckOrders() async {
    stuckOrders = await ApiRepo().fetchStuckOrders();
    print('find Stuck orders' + stuckOrders.toString());
    if(mounted){
    setState(() {
      
    });
    }
  }

  callinitial() async {
    getResturantData();
    getResturentStatus();

    Timer(const Duration(seconds: 3), () {
      if (tokenValue == '') {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (BuildContext context) => TokenGenerate()),
            (route) => false);
      } else {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (BuildContext context) => AllOrderPageScreen()),
            (route) => false);
      }
    });
    
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: themecolor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              splshimge,
              height: size.height * 0.15,
            ),
            SizedBox(
              height: size.height * 0.03,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    'PamMeal.de',
                    style: TextStyle(
                        color: Colors.white, fontSize: size.height * 0.04),
                  ),
                ),
                Center(
                  child: Text(
                    'Iss richting, alte dein Hera fur Kinder',
                    style: TextStyle(
                        color: Colors.white, fontSize: size.height * 0.014),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
