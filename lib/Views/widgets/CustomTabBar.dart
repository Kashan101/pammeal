// import 'package:flutter/material.dart';

// import '../screens/homeScreens/homePage.dart';
// import '../screens/homeScreens/newOrderScreen.dart';
// import '../screens/homeScreens/reportsScreen.dart';

// class CustomTabBar extends StatefulWidget {
//   const CustomTabBar({Key? key}) : super(key: key);

//   @override
//   State<CustomTabBar> createState() => _CustomTabBarState();
// }

// class _CustomTabBarState extends State<CustomTabBar> {
//   List<String>text=[
//     'All Orders',
//     'New orders',
//     'Recent',
//     'Processing',
//     'Completed'
//   ];
//   List Screens=[
//     HompageScreen(),
//     NewOrderScreen(),
//     ReportsScreen(),
//     ReportsScreen(),
//     ReportsScreen(),
//   ];
//   @override
//   Widget build(BuildContext context) {
//     var size= MediaQuery.of(context).size;
//     return   DefaultTabController(
//       length: 5,
//       child: Container(
//         height: size.height*0.08,
//         width: size.width,
//         child: ListView.builder(
//             itemCount: text.length,
//             scrollDirection: Axis.horizontal,
//             itemBuilder: (context, index){
//               return  InkWell(
//                 onTap: (){
//                   Navigator.push(context, MaterialPageRoute(builder: (_)=>Screens[index]));
//                 },
//                 child: Container(
//                   margin: EdgeInsets.only(left: size.width*0.02),
//                   child: Padding(
//                     padding: EdgeInsets.only(left:size.width*0.04,right: size.width*0.04),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(text[index]),

//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             }),
//       ),
//     );
//   }
// }
