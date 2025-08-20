import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Constants/images.dart';
import 'package:pammeal/Views/screens/homeScreens/dailyReport.dart';
import 'package:pammeal/Views/screens/homeScreens/sharedPrefrences.dart';
import 'package:pammeal/Views/screens/homeScreens/tokenGenerate.dart';
import 'package:pammeal/Views/screens/homeScreens/weeklyReport.dart';
import 'package:pammeal/appprovider/appProvider.dart';
import 'package:pammeal/service/global.dart' as globals;

class DrawerScreen extends StatefulWidget {
  DrawerScreen({Key? key}) : super(key: key);

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  bool? switchValue = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // getResStatus();
  }

  var resturantStatus;
  getResStatus() async {
    debugPrint('isOPen..........' + resturantStatus.toString());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Drawer(
      child: Container(
        margin: EdgeInsets.only(
            left: size.width * 0.04,
            right: size.width * 0.04,
            top: size.height * 0.03),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      splshimge,
                      height: size.height * 0.05,
                    ),
                    SizedBox(
                      width: size.width * 0.02,
                    ),
                    Text(
                      "PamMeal",
                      style: TextStyle(
                          fontSize: size.height * 0.022, color: themecolor
                          // fontFamily: "Mdemi",
                          ),
                    ),
                  ],
                ),
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.close,
                    )),
              ],
            ),
            SizedBox(
              height: size.height * 0.03,
            ),
            Row(
              children: [
                Text(
                  "Open Status",
                  style: TextStyle(
                    fontSize: size.height * 0.018,
                    fontFamily: "Mdemi",
                  ),
                ),
                Transform.scale(
                  scale: 0.6,
                  child: CupertinoSwitch(
                    value: globals.resOpenStatus!,
                    onChanged: (value) async {
                      if (value) {
                        print('1st' + value.toString());
                        globals.resOpenStatus = value;
                        // print('2nd ' + globals.resOpenStatus.toString());
                        setState(() {});
                        resturantStatus =
                            await ApiRepo().fetchRestaurantStatus('1');
                        // print('3nd ' + resturantStatus.toString());
                        await Sharedpref().setResturentStatus(true);
                        setState(() {});
                      } else {
                        // print('1st' + value.toString());
                        globals.resOpenStatus = value;
                        setState(() {});

                        // print('2nd ' + globals.resOpenStatus.toString());
                        resturantStatus =
                            await ApiRepo().fetchRestaurantStatus('0');
                        // print('3nd ' + resturantStatus.toString());
                        await Sharedpref().setResturentStatus(false);
                        setState(() {});
                      }
                    },
                    activeColor: newordrclr,
                  ),
                )
              
              ],
            ),
            SizedBox(
              height: size.height * 0.03,
            ),
            Row(
              children: [
                InkWell(
                   onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => WeeklyReportScreen()));
              },
                  child: Container(
                    width: size.width*0.3,
                    height: size.height*0.05,
                     decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                            color: themecolor,

                    ),
                    // color: themecolor,
                    child: Center(
                      child: Text(
                        "Weekly Report",
                        style: TextStyle(
                          fontSize: size.height * 0.02,
                          color: Colors.white,
                          fontFamily: "Dbold",
                        ),
                      ),
                    ),
                  ),
                ),
                Container()
              ],
            ),
            SizedBox(
              height: size.height * 0.04,
            ),
            Row(
              children: [
                InkWell(
                  onTap: (){
                     Navigator.push(context,
                    MaterialPageRoute(builder: (_) => DailyReportScreen()));
                  },
                  child: Container(
                      width: size.width*0.3,
                        height: size.height*0.05,
                         decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                            color: themecolor,

                    ),
                        // color: themecolor,
                    child: Center(
                      child: Text(
                        "Daily Report",
                        style: TextStyle(
                          fontSize: size.height * 0.02,
                          color: Colors.white,
                          fontFamily: "Dbold",
                        ),
                      ),
                    ),
                  ),
                ),
                Container()
              ],
            ),
            SizedBox(
              height: size.height * 0.04,
            ),
            Row(
              children: [
                InkWell(
                   onTap: ()async{
                await Sharedpref().removeToken();
                await Sharedpref().removeResturentStatus(Sharedpref().resturentStatusKey);
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>TokenGenerate()),(route)=>false);
              },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                            color: themecolor,

                    ),
                    width: size.width*0.3,
                            height: size.height*0.05,
                            
                    child: Center(
                      child: Text(
                        "Logout",
                        style: TextStyle(
                          fontSize: size.height * 0.02,
                          color: Colors.white,
                          fontFamily: "Dbold",
                        ),
                      ),
                    ),
                    
                  ),
                ),
                Container()
              ],
            )
          ],
        ),
      ),
    );
  }
}
