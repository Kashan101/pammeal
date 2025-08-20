import 'package:flutter/material.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Constants/images.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Scaffold(
         appBar: AppBar(
            backgroundColor: themecolor,
            leading: InkWell(
              onTap: () async {
                // await getData();
              },
              child: Icon(
                Icons.menu,
                color: Colors.white,
              ),
            ),
            centerTitle: true,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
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
                  style: TextStyle(fontSize: size.height * 0.02),
                ),
              ],
            ),
            actions: [Image.asset(notfiction)],
          ),
        body: Column(
          children: [
            TabBar(
                indicatorColor: Colors.white.withOpacity(0),
                    isScrollable: true,
                      labelColor: Colors.black,
                      unselectedLabelColor: textcolor,
                      labelStyle: TextStyle(
                        fontSize: size.height*0.015
                      ),
                      indicatorSize: TabBarIndicatorSize.tab, tabs: [
                        Tab(
                          child: Text('All Orders'),
                        ),
                        Tab(
                          child: Text('Weekly Report'),
                        ),
                        Tab(
                          child: Text('Daily Report'),
                        )
                      ],),
                      TabBarView(children: [

                        
                      ])
          ],
        ),
                  
      ),
    );
  }

}