import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:pammeal/Views/screens/homeScreens/Notifications.dart';
import 'package:pammeal/Views/screens/homeScreens/allOrderPage.dart';
import 'package:pammeal/Views/screens/initialScreens/splashScreen.dart';
import 'package:pammeal/appprovider/appProvider.dart';
import 'package:provider/provider.dart';



Future <void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  NotificationService().init();
  
  runApp(
    
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ApiRepo()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home:SplashScreen()
        ),
      )
  );
}
  
               
   
   

