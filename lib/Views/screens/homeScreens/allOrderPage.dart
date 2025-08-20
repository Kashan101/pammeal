import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Constants/images.dart';
import 'package:pammeal/Views/screens/homeScreens/Notifications.dart';
import 'package:pammeal/Views/screens/homeScreens/drawerScreen.dart';
import 'package:pammeal/Views/screens/homeScreens/newOrderDetailScreen.dart';
import 'package:pammeal/Views/screens/homeScreens/printNewOrderScreen.dart';
import 'package:pammeal/Views/screens/homeScreens/sharedPrefrences.dart';
import 'package:steps_indicator/steps_indicator.dart';

import '../../../appprovider/appProvider.dart';

class AllOrderPageScreen extends StatefulWidget {
  AllOrderPageScreen({
    Key? key,
  }) : super(key: key);
  // String? payload;

  @override
  State<AllOrderPageScreen> createState() => _AllOrderPageScreenState();
}

class _AllOrderPageScreenState extends State<AllOrderPageScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  NotificationService _notificationService = NotificationService();
  int? selectedIndex = -1;

  DateTime? dateTime;
  Timer? apiTimer;
  @override
  void initState() {
    dateTime = DateTime.now();
    // TODO: implement initState
    super.initState();

    getData();
    receivedOrdersList();
    getCompletedData();
    getPreparingData();
    setNotifyStatus();
    // getNotificationStatus();
    // orderTimeExtent();
  }

  setNotifyStatus() {
    Future.delayed(Duration(seconds: 10), () async {
      setState(() {
        getData();
      });
    });
    apiTimer = Timer.periodic(
      const Duration(minutes: 2),
      (timer) async {
        /// callback will be executed every 1 second, increament a count value
        /// on each callback

        // print('this should be print after 2 mintues');
        setState(() {
          getData();
        });
      },
    );
  }

  var notificationStatus;

  updateNotificationStatus(String value, String orderID) async {
    notificationStatus =
        await ApiRepo().fetchNotificationStatus(value, orderID);

    // print('transaction status updated......' + notificationStatus.toString());
    setState(() {});
  }

  var updateOrderStatus;
  orderStatusChanged(String value, String orderId) async {
    updateOrderStatus = await ApiRepo().updateOrderStatus(value, orderId);

    // print(
    //     'Order status changes to prepare......' + updateOrderStatus.toString());
    setState(() {});
  }

  var isReceivedUpdate;
  receivedStatusUpdated(String orderId) async {
    isReceivedUpdate = await ApiRepo().isReceivedUpdatedStatus(orderId);

    print('transaction second attempt flag were updated......' +
        updateOrderStatus.toString());
    setState(() {});
  }

  List<dynamic>? receivedTransaction;
  Future<List<dynamic>?> receivedOrdersList() async {
    receivedTransaction = await ApiRepo().fetchAllOrderList(
      'Received',
    );
    // print('received Orders are....' +
    //     receivedTransaction![0]['order_id'].toString());
    return receivedTransaction;
  }

  List<dynamic>? newTransactins;
  Future<List<dynamic>?> getData() async {
    newTransactins = await ApiRepo().fetchApiListOrder(
      '',
    );
    // List<dynamic> newTrantemp = [];
    // setState(() {});
    // print("123456::" + newTransactins.toString());
    if (newTransactins != null) {
      if (newTransactins![0]['result'] != 'no_data') {
        // debugPrint('dat dat data');

        for (var data in newTransactins!) {
          if (data['is_received']) {
            await _notificationService.showNotifications();
            // showCustomDialog(context, data);
          
          } else {
            showCustomDialog(context, data);
            await _notificationService.showNotifications();
          }
        }
      } else {
        // debugPrint('There is no data');
        // debugPrint('There is no data');

        // debugPrint('There is no data');
      }
    }
    // setState(() {});
    return newTransactins;
    // print("============================================");
    // print(pendinOrder);
    // print("============================================");
  }

  // List<dynamic>? preparingOrders;
  Future<List<dynamic>?> getPreparingData() async {
    return await ApiRepo().fetchAllOrderList(
      'Prepare',
    );
    // setState(() {});
    // print("============================================");
    // print(preparingOrders.toString());
    // print("============================================");
    // return preparingOrders;
  }

  List<dynamic>? compeletedOrder;
  Future<List<dynamic>?> getCompletedData() async {
    compeletedOrder = await ApiRepo().fetchAllOrderList(
      'Completed',
    );
    // setState(() {});
    // print("============================================");
    // print(compeletedOrder);
    // print("============================================");
    return compeletedOrder;
  }

  // var timeExtent;
  // orderTimeExtent()async{
  //   timeExtent=await ApiRepo().fetchOrderTimeExtent();
  //   setState(() {

  //   });
  // }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      key: _scaffoldKey,
      drawer: DrawerScreen(),
      appBar: AppBar(
        backgroundColor: themecolor,
        leading: InkWell(
          onTap: () => _scaffoldKey.currentState!.openDrawer(),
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
      body: Container(
        child: Padding(
          padding: EdgeInsets.only(
            left: size.width * 0.04,
            right: size.width * 0.04,
          ),
          child: receivedTransaction != null
              ? ListView(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: size.height * 0.02),
                      child: Center(
                        child: Text(
                          'Home Page',
                          style: TextStyle(
                              fontSize: size.height * 0.02,
                              fontFamily: "Mdemi"),
                        ),
                      ),
                    ),
                    Text(
                      'New orders',
                      style: TextStyle(
                          fontSize: size.height * 0.02,
                          color: newordrclr,
                          fontFamily: "Dbold"),
                    ),
                    Container(
                        // height: size.height * 0.3,
                        width: size.width,
                        child: InkWell(
                            onTap: () {},
                            child:
                                // preparingOrders!=null?
                                FutureBuilder<List<dynamic>?>(
                              future: receivedOrdersList(),
                              builder: (BuildContext context,
                                  AsyncSnapshot snapshot) {
                                if (snapshot.data != null) {
                                  if (snapshot.data[0]['result'] != 'no_data') {
                                    List<dynamic>? receivedData = snapshot.data;
                                    return snapshot.hasData
                                        ? ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: receivedData!.length,
                                            itemBuilder: (context, index) {
                                              return InkWell(
                                                onTap: () {
                                                  // print(getData![index]['order_id']);
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (_) =>
                                                              PrintOrderScreen(
                                                                newTransactins:
                                                                    receivedData[
                                                                        index],
                                                                time: null,
                                                              )));
                                                },
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                        height:
                                                            size.height * 0.02),
                                                    Stack(
                                                      children: [
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.06,
                                                              width:
                                                                  size.width *
                                                                      0.2,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    newordrclr,
                                                                borderRadius: BorderRadius.only(
                                                                    topLeft: Radius
                                                                        .circular(
                                                                            10)),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    left: size
                                                                            .width *
                                                                        0.03),
                                                                child: Row(
                                                                  children: [
                                                                    Text(
                                                                      'New',
                                                                      style: TextStyle(
                                                                          fontSize: size.height *
                                                                              0.02,
                                                                          color: Colors
                                                                              .white,
                                                                          fontFamily:
                                                                              "Dreglr"),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.06,
                                                              width:
                                                                  size.width *
                                                                      0.72,
                                                              decoration: BoxDecoration(
                                                                  color:
                                                                      themecolor,
                                                                  borderRadius:
                                                                      BorderRadius.only(
                                                                          topRight:
                                                                              Radius.circular(10))),
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    right: size
                                                                            .width *
                                                                        0.02),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    receivedData[index]['order_asap_flag'].toString() =='0'
                                                                        ? Image.asset(
                                                                            timer)
                                                                        : Text(
                                                                            'ASAP',
                                                                            style:
                                                                                TextStyle(
                                                                              color: Colors.white,
                                                                              fontFamily: "Dbold",
                                                                              fontSize: size.height * 0.02,
                                                                            ),
                                                                          ),
                                                                    SizedBox(
                                                                      width: size
                                                                              .width *
                                                                          0.02,
                                                                    ),
                                                                    Text(
                                                                      receivedData[
                                                                              index]
                                                                          [
                                                                          'formated_time'],
                                                                      // dateTime!.difference(DateTime.parse(receivedData[index]['order_time'])).toString().split(':')[0] ==
                                                                      //         "0"
                                                                      //     ? dateTime!.difference(DateTime.parse(receivedData[index]['order_time'])).toString().split(':')[1] == "0"
                                                                      //         ? ' ${dateTime!.difference(DateTime.parse(receivedData[index]['order_time'])).toString().split(':')[2].split(".")[0]} sec ago'
                                                                      //         : ' ${dateTime!.difference(DateTime.parse(receivedData[index]['order_time'])).toString().split(':')[1]} mints ago'
                                                                      //     : ' ${dateTime!.difference(DateTime.parse(receivedData[index]['order_time'])).toString().split(':')[0]} hours ago',
                                                                      style: TextStyle(
                                                                          fontSize: size.height *
                                                                              0.022,
                                                                          color: Colors
                                                                              .white,
                                                                          fontFamily:
                                                                              'Dbold'),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              top: size.height *
                                                                  0.05),
                                                          height: size.height *
                                                              0.25,
                                                          width: size.width,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: Padding(
                                                            padding: EdgeInsets.only(
                                                                left:
                                                                    size.width *
                                                                        0.02,
                                                                right:
                                                                    size.width *
                                                                        0.02,
                                                                top:
                                                                    size.height *
                                                                        0.02,
                                                                bottom:
                                                                    size.height *
                                                                        0.02),
                                                            child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceAround,
                                                                children: [
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Text(
                                                                            '#',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Mdemi'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${receivedData[index]['order_id']}',
                                                                            style:
                                                                                TextStyle(fontSize: size.height * 0.018, fontFamily: 'Mdemi'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        children: [
                                                                          Text(
                                                                            'Paid by',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          receivedData[index]['order_payment_method'].toString() == 'BAR'
                                                                              ? Image.asset(cashpayment)
                                                                              : receivedData[index]['order_payment_method'].toString() == 'PAYPAL'
                                                                                  ? Image.asset(card)
                                                                                  : receivedData[index]['order_payment_method'].toString() == 'PAMPAY'
                                                                                      ? Image.asset(pampay, height: size.height * 0.03)
                                                                                      : receivedData[index]['order_optional_payment_method'].toString() == 'PAMPAY'
                                                                                          ? Image.asset(pampay + card, height: size.height * 0.03)
                                                                                          : Image.asset(pampay + cashpayment, height: size.height * 0.03),
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              location),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${receivedData[index]['client_address']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: Colors.black,
                                                                                fontFamily: 'Mdemi'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        children: [
                                                                          receivedData[index]['order_delivery_type'] == 'L'
                                                                              ? Text(
                                                                                  'Delivery ',
                                                                                  style: TextStyle(fontSize: size.height * 0.018, color: textcolor, fontFamily: 'Dreglr'),
                                                                                )
                                                                              : Text(
                                                                                  'Pickup ',
                                                                                  style: TextStyle(fontSize: size.height * 0.018, color: textcolor, fontFamily: 'Dreglr'),
                                                                                ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          receivedData[index]['order_delivery_type'] == 'L'
                                                                              ? Image.asset(car)
                                                                              : Image.asset(orderpickup)
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              user),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${receivedData[index]['client_name']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            'Total',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.022,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.015,
                                                                          ),
                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.end,
                                                                            children: [
                                                                              Text(
                                                                                '\€ ${receivedData[index]['order_price']}',
                                                                                style: TextStyle(fontSize: size.height * 0.022, color: themecolor, fontFamily: 'Dreglr'),
                                                                              ),
                                                                            ],
                                                                          )
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              phone),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${receivedData[index]['client_phone']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      // Row(
                                                                      //   children: [
                                                                      //     Column(
                                                                      //       children: [
                                                                      //         Text(
                                                                      //           'Cash On',
                                                                      //           style: TextStyle(
                                                                      //               fontSize: size.height *
                                                                      //                   0.01,
                                                                      //               color:
                                                                      //                   themecolor,
                                                                      //               fontFamily:
                                                                      //                   'Dbold'),
                                                                      //         ),
                                                                      //         Text(
                                                                      //           'Delivery',
                                                                      //           style: TextStyle(
                                                                      //               fontSize: size.height *
                                                                      //                   0.01,
                                                                      //               color:
                                                                      //                   themecolor,
                                                                      //               fontFamily:
                                                                      //                   'Dbold'),
                                                                      //         ),
                                                                      //       ],
                                                                      //     )
                                                                      //   ],
                                                                      // )
                                                                    ],
                                                                  ),
                                                                  Container(
                                                                    child:
                                                                        ElevatedButton(
                                                                      onPressed:
                                                                          () {
                                                                        orderStatusChanged(
                                                                            'Prepare',
                                                                            receivedData[index]['order_id'].toString());
                                                                      },
                                                                      child: Text(
                                                                          'Change'),
                                                                      style: ButtonStyle(
                                                                          backgroundColor:
                                                                              MaterialStateProperty.all(Color(0xff04CE13))),
                                                                    ),
                                                                    alignment:
                                                                        Alignment
                                                                            .bottomRight,
                                                                  ),
                                                                ]),
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              );
                                            })
                                        : Text('No data Found');
                                  } else {
                                    return Center(child: Text("No data"));
                                  }
                                } else {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: themecolor,
                                    ),
                                  );
                                }
                              },
                            )
                            // :Text('No Data')

                            )),
                    // :Text('No Data')),
                    SizedBox(
                      height: size.height * 0.015,
                    ),
                    Text(
                      'Under Preparation',
                      style: TextStyle(
                          fontSize: size.height * 0.02,
                          color: pendnordrclr,
                          fontFamily: "Dbold"),
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    // preparingOrders != null
                    //     ?
                    Container(
                        // height: size.height * 0.3,
                        width: size.width,
                        child: InkWell(
                            onTap: () {},
                            child:
                                // preparingOrders!=null?
                                FutureBuilder<List<dynamic>?>(
                              future: getPreparingData(),
                              builder: (BuildContext context,
                                  AsyncSnapshot snapshot) {
                                if (snapshot.data != null) {
                                  if (snapshot.data[0]['result'] != 'no_data') {
                                    List<dynamic>? getPreparingData =
                                        snapshot.data;
                                    return snapshot.hasData
                                        ? ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: getPreparingData!.length,
                                            itemBuilder: (context, index) {
                                              return InkWell(
                                                onTap: () {
                                                  // print(getData![index]['order_id']);
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (_) =>
                                                              PrintOrderScreen(
                                                                newTransactins:
                                                                    getPreparingData[
                                                                        index],
                                                                time: null,
                                                              )));
                                                },
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                        height:
                                                            size.height * 0.02),
                                                    Stack(
                                                      children: [
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.06,
                                                              width:
                                                                  size.width *
                                                                      0.2,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    pendnordrclr,
                                                                borderRadius: BorderRadius.only(
                                                                    topLeft: Radius
                                                                        .circular(
                                                                            10)),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    left: size
                                                                            .width *
                                                                        0.03),
                                                                child: Row(
                                                                  children: [
                                                                    Text(
                                                                      'Preparing',
                                                                      style: TextStyle(
                                                                          fontSize: size.height *
                                                                              0.02,
                                                                          color: Colors
                                                                              .white,
                                                                          fontFamily:
                                                                              "Dreglr"),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.06,
                                                              width:
                                                                  size.width *
                                                                      0.72,
                                                              decoration: BoxDecoration(
                                                                  color:
                                                                      themecolor,
                                                                  borderRadius:
                                                                      BorderRadius.only(
                                                                          topRight:
                                                                              Radius.circular(10))),
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    right: size
                                                                            .width *
                                                                        0.02),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    getPreparingData[index]['order_asap_flag'].toString() =='0'
                                                                        ? Image.asset(
                                                                            timer)
                                                                        : Text(
                                                                            'ASAP',
                                                                            style:
                                                                                TextStyle(
                                                                              color: Colors.white,
                                                                              fontFamily: "Dbold",
                                                                              fontSize: size.height * 0.02,
                                                                            ),
                                                                          ),
                                                                    SizedBox(
                                                                      width: size
                                                                              .width *
                                                                          0.02,
                                                                    ),
                                                                    Text(
                                                                      getPreparingData[
                                                                              index]
                                                                          [
                                                                          'formated_time'],

                                                                      // dateTime!.difference(DateTime.parse(getPreparingData[index]['order_time'])).toString().split(':')[0] ==
                                                                      //         "0"
                                                                      //     ? dateTime!.difference(DateTime.parse(getPreparingData[index]['order_time'])).toString().split(':')[1] == "0"
                                                                      //         ? 'Received ${dateTime!.difference(DateTime.parse(getPreparingData[index]['order_time'])).toString().split(':')[2].split(".")[0]} sec ago'
                                                                      //         : 'Received ${dateTime!.difference(DateTime.parse(getPreparingData[index]['order_time'])).toString().split(':')[1]} mints ago'
                                                                      //     : 'Received ${dateTime!.difference(DateTime.parse(getPreparingData[index]['order_time'])).toString().split(':')[0]} hours ago',
                                                                      style: TextStyle(
                                                                          fontSize: size.height *
                                                                              0.02,
                                                                          color: Colors
                                                                              .white,
                                                                          fontFamily:
                                                                              'Dbold'),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              top: size.height *
                                                                  0.05),
                                                          height: size.height *
                                                              0.25,
                                                          width: size.width,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: Padding(
                                                            padding: EdgeInsets.only(
                                                                left:
                                                                    size.width *
                                                                        0.02,
                                                                right:
                                                                    size.width *
                                                                        0.02,
                                                                top:
                                                                    size.height *
                                                                        0.02,
                                                                bottom:
                                                                    size.height *
                                                                        0.02),
                                                            child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceAround,
                                                                children: [
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Text(
                                                                            '#',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Mdemi'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getPreparingData[index]['order_id']}',
                                                                            style:
                                                                                TextStyle(fontSize: size.height * 0.018, fontFamily: 'Mdemi'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        children: [
                                                                          Text(
                                                                            'Paid by ',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          getPreparingData[index]['order_payment_method'].toString() == 'BAR'
                                                                              ? Image.asset(cashpayment)
                                                                              : getPreparingData[index]['order_payment_method'].toString() == 'PAYPAL'
                                                                                  ? Image.asset(card)
                                                                                  : getPreparingData[index]['order_payment_method'].toString() == 'PAMPAY'
                                                                                      ? Image.asset(
                                                                                          pampay,
                                                                                          height: size.height * 0.03,
                                                                                        )
                                                                                      : getPreparingData[index]['order_optional_payment_method'].toString() == 'PAMPAY'
                                                                                          ? Image.asset(
                                                                                              pampay + card,
                                                                                              height: size.height * 0.03,
                                                                                            )
                                                                                          : Image.asset(
                                                                                              pampay + cashpayment,
                                                                                              height: size.height * 0.03,
                                                                                            ),
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              location),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getPreparingData[index]['client_address']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: Colors.black,
                                                                                fontFamily: 'Mdemi'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        children: [
                                                                          getPreparingData[index]['order_delivery_type'] == 'L'
                                                                              ? Text(
                                                                                  'Delivery ',
                                                                                  style: TextStyle(fontSize: size.height * 0.018, color: textcolor, fontFamily: 'Dreglr'),
                                                                                )
                                                                              : Text(
                                                                                  'Pickup ',
                                                                                  style: TextStyle(fontSize: size.height * 0.018, color: textcolor, fontFamily: 'Dreglr'),
                                                                                ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          getPreparingData[index]['order_delivery_type'] == 'L'
                                                                              ? Image.asset(car)
                                                                              : Image.asset(orderpickup)
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              user),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getPreparingData[index]['client_name']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            'Total',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.022,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.015,
                                                                          ),
                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.end,
                                                                            children: [
                                                                              Text(
                                                                                '\€ ${getPreparingData[index]['order_price']}',
                                                                                style: TextStyle(fontSize: size.height * 0.022, color: themecolor, fontFamily: 'Dreglr'),
                                                                              ),
                                                                            ],
                                                                          )
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              phone),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getPreparingData[index]['client_phone']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      // Row(
                                                                      //   children: [
                                                                      //     Column(
                                                                      //       children: [
                                                                      //         Text(
                                                                      //           'Cash On',
                                                                      //           style: TextStyle(
                                                                      //               fontSize: size.height *
                                                                      //                   0.01,
                                                                      //               color:
                                                                      //                   themecolor,
                                                                      //               fontFamily:
                                                                      //                   'Dbold'),
                                                                      //         ),
                                                                      //         Text(
                                                                      //           'Delivery',
                                                                      //           style: TextStyle(
                                                                      //               fontSize: size.height *
                                                                      //                   0.01,
                                                                      //               color:
                                                                      //                   themecolor,
                                                                      //               fontFamily:
                                                                      //                   'Dbold'),
                                                                      //         ),
                                                                      //       ],
                                                                      //     )
                                                                      //   ],
                                                                      // )
                                                                    ],
                                                                  ),
                                                                  Container(
                                                                    child:
                                                                        ElevatedButton(
                                                                      onPressed:
                                                                          () {
                                                                        orderStatusChanged(
                                                                            'Completed',
                                                                            getPreparingData[index]['order_id'].toString());
                                                                      },
                                                                      child: Text(
                                                                          'Change'),
                                                                      style: ButtonStyle(
                                                                          backgroundColor:
                                                                              MaterialStateProperty.all(Color(0xffFFBA1D))),
                                                                    ),
                                                                    alignment:
                                                                        Alignment
                                                                            .bottomRight,
                                                                  ),
                                                                ]),
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              );
                                            })
                                        : Text('No data Found');
                                  } else {
                                    return Center(child: Text("No data"));
                                  }
                                } else {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: themecolor,
                                    ),
                                  );
                                }
                              },
                            )
                            // :Text('No Data')

                            )),
                    // : Text('NO Data Found'),
                    SizedBox(
                      height: size.height * 0.015,
                    ),
                    Text(
                      'Completed',
                      style: TextStyle(
                          fontSize: size.height * 0.02,
                          color: compltordrclr,
                          fontFamily: "Dbold"),
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    Container(
                        // height: size.height * 0.3,
                        width: size.width,
                        child: InkWell(
                            onTap: () {},
                            child:
                                // preparingOrders!=null?
                                FutureBuilder<List<dynamic>?>(
                              future: getCompletedData(),
                              builder: (BuildContext context,
                                  AsyncSnapshot snapshot) {
                                if (snapshot.data != null) {
                                  if (snapshot.data[0]['result'] != 'no_data') {
                                    List<dynamic>? getCompletedData =
                                        snapshot.data;
                                    return snapshot.hasData
                                        ? ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: getCompletedData!.length,
                                            itemBuilder: (context, index) {
                                              return InkWell(
                                                onTap: () {
                                                  // print(getData![index]['order_id']);
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (_) =>
                                                              PrintOrderScreen(
                                                                newTransactins:
                                                                    getCompletedData[
                                                                        index],
                                                                time: null,
                                                              )));
                                                },
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                        height:
                                                            size.height * 0.02),
                                                    Stack(
                                                      children: [
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.06,
                                                              width:
                                                                  size.width *
                                                                      0.2,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    compltordrclr,
                                                                borderRadius: BorderRadius.only(
                                                                    topLeft: Radius
                                                                        .circular(
                                                                            10)),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    left: size
                                                                            .width *
                                                                        0.03),
                                                                child: Row(
                                                                  children: [
                                                                    Text(
                                                                      'Completed',
                                                                      style: TextStyle(
                                                                          fontSize: size.height *
                                                                              0.02,
                                                                          color: Colors
                                                                              .white,
                                                                          fontFamily:
                                                                              "Dreglr"),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.06,
                                                              width:
                                                                  size.width *
                                                                      0.72,
                                                              decoration: BoxDecoration(
                                                                  color:
                                                                      themecolor,
                                                                  borderRadius:
                                                                      BorderRadius.only(
                                                                          topRight:
                                                                              Radius.circular(10))),
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    right: size
                                                                            .width *
                                                                        0.02),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    getCompletedData[index]['order_asap_flag'].toString()=='0'
                                                                        ? Image.asset(
                                                                            timer)
                                                                        : Text(
                                                                            'ASAP',
                                                                            style:
                                                                                TextStyle(
                                                                              color: Colors.white,
                                                                              fontFamily: "Dbold",
                                                                              fontSize: size.height * 0.02,
                                                                            ),
                                                                          ),
                                                                    SizedBox(
                                                                      width: size
                                                                              .width *
                                                                          0.02,
                                                                    ),
                                                                    Text(
                                                                      getCompletedData[
                                                                              index]
                                                                          [
                                                                          'formated_time'],
                                                                      // dateTime!.difference(DateTime.parse(getCompletedData[index]['order_time'])).toString().split(':')[0] ==
                                                                      //         "0"
                                                                      //     ? dateTime!.difference(DateTime.parse(getCompletedData[index]['order_time'])).toString().split(':')[1] == "0"
                                                                      //         ? 'Received ${dateTime!.difference(DateTime.parse(getCompletedData[index]['order_time'])).toString().split(':')[2].split(".")[0]} sec ago'
                                                                      //         : 'Received ${dateTime!.difference(DateTime.parse(getCompletedData[index]['order_time'])).toString().split(':')[1]} mints ago'
                                                                      //     : 'Received ${dateTime!.difference(DateTime.parse(getCompletedData[index]['order_time'])).toString().split(':')[0]} hours ago',
                                                                      style: TextStyle(
                                                                          fontSize: size.height *
                                                                              0.018,
                                                                          color: Colors
                                                                              .white,
                                                                          fontFamily:
                                                                              'Dbold'),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              top: size.height *
                                                                  0.05),
                                                          height: size.height *
                                                              0.25,
                                                          width: size.width,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: Padding(
                                                            padding: EdgeInsets.only(
                                                                left:
                                                                    size.width *
                                                                        0.02,
                                                                right:
                                                                    size.width *
                                                                        0.02,
                                                                top:
                                                                    size.height *
                                                                        0.02,
                                                                bottom:
                                                                    size.height *
                                                                        0.02),
                                                            child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceAround,
                                                                children: [
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Text(
                                                                            '#',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Mdemi'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getCompletedData[index]['order_id']}',
                                                                            style:
                                                                                TextStyle(fontSize: size.height * 0.018, fontFamily: 'Mdemi'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        children: [
                                                                          Text(
                                                                            'Paid by ',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          getCompletedData[index]['order_payment_method'].toString() == 'BAR'
                                                                              ? Image.asset(cashpayment)
                                                                              : getCompletedData[index]['order_payment_method'].toString() == 'PAYPAL'
                                                                                  ? Image.asset(card)
                                                                                  : getCompletedData[index]['order_payment_method'].toString() == 'PAMPAY'
                                                                                      ? Image.asset(
                                                                                          pampay,
                                                                                          height: size.height * 0.03,
                                                                                        )
                                                                                      : getCompletedData[index]['order_optional_payment_method'].toString() == 'PAMPAY'
                                                                                          ? Image.asset(pampay + card)
                                                                                          : Image.asset(pampay + cashpayment),
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              location),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getCompletedData[index]['client_address']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: Colors.black,
                                                                                fontFamily: 'Mdemi'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        children: [
                                                                          getCompletedData[index]['order_delivery_type'] == 'L'
                                                                              ? Text(
                                                                                  'Delivery',
                                                                                  style: TextStyle(fontSize: size.height * 0.018, color: textcolor, fontFamily: 'Dreglr'),
                                                                                )
                                                                              : Text(
                                                                                  'Pickup',
                                                                                  style: TextStyle(fontSize: size.height * 0.018, color: textcolor, fontFamily: 'Dreglr'),
                                                                                ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          getCompletedData[index]['order_delivery_type'] == 'L'
                                                                              ? Image.asset(car)
                                                                              : Image.asset(orderpickup)
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              user),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getCompletedData[index]['client_name']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            'Total',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.022,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.015,
                                                                          ),
                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.end,
                                                                            children: [
                                                                              Text(
                                                                                '\€ ${getCompletedData[index]['order_price']}',
                                                                                style: TextStyle(fontSize: size.height * 0.022, color: themecolor, fontFamily: 'Dreglr'),
                                                                              ),
                                                                            ],
                                                                          )
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                              phone),
                                                                          SizedBox(
                                                                            width:
                                                                                size.width * 0.02,
                                                                          ),
                                                                          Text(
                                                                            '${getCompletedData[index]['client_phone']}',
                                                                            style: TextStyle(
                                                                                fontSize: size.height * 0.018,
                                                                                color: textcolor,
                                                                                fontFamily: 'Dreglr'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      // Row(
                                                                      //   children: [
                                                                      //     Column(
                                                                      //       children: [
                                                                      //         Text(
                                                                      //           'Cash On',
                                                                      //           style: TextStyle(
                                                                      //               fontSize: size.height *
                                                                      //                   0.01,
                                                                      //               color:
                                                                      //                   themecolor,
                                                                      //               fontFamily:
                                                                      //                   'Dbold'),
                                                                      //         ),
                                                                      //         Text(
                                                                      //           'Delivery',
                                                                      //           style: TextStyle(
                                                                      //               fontSize: size.height *
                                                                      //                   0.01,
                                                                      //               color:
                                                                      //                   themecolor,
                                                                      //               fontFamily:
                                                                      //                   'Dbold'),
                                                                      //         ),
                                                                      //       ],
                                                                      //     )
                                                                      //   ],
                                                                      // )
                                                                    ],
                                                                  ),
                                                                ]),
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              );
                                            })
                                        : Text('No data Found');
                                  } else {
                                    return Center(child: Text("No data"));
                                  }
                                } else {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: themecolor,
                                    ),
                                  );
                                }
                              },
                            )
                            // :Text('No Data')

                            )),
                  ],
                )
              : Center(
                  child: CircularProgressIndicator(
                  color: themecolor,
                )),
        ),
      ),
    );
  }

  String? time;
  void showCustomDialog(BuildContext context, dynamic newTransactins) {
    var size = MediaQuery.of(context).size;
    List timeData = [
      '10 min',
      '20 min',
      '30 min',
      '40 min',
    ];
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext setSte) {

          return StatefulBuilder(builder: (context, setSte) {
            return Container(
              child: Wrap(
                children: <Widget>[
                  Dialog(
                      alignment: AlignmentDirectional.bottomCenter,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0)),
                      //this right here
                      child: Padding(
                        padding: EdgeInsets.only(
                            left: size.width * 0.03,
                            right: size.width * 0.03,
                            top: size.width * 0.02,
                            bottom: size.height * 0.02),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Center(
                                child: Text(
                                  'New Transaction Received',
                                  style: TextStyle(
                                      fontSize: size.height * 0.018,
                                      fontFamily: "Dbold",
                                      color: themecolor),
                                ),
                              ),
                              Text(
                                newTransactins['formated_time'],
                                style: TextStyle(
                                    fontSize: size.height * 0.024,
                                    fontFamily: "Mdemi"),
                              ),
                              Text(
                                'Delivery Time',
                                style: TextStyle(
                                    fontSize: size.height * 0.015,
                                    fontFamily: "Dreglr",
                                    color: textcolor),
                              ),
                              SizedBox(
                                height: size.height * 0.01,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${newTransactins['order_id']}',
                                    style: TextStyle(
                                      fontSize: size.height * 0.015,
                                    ),
                                  ),
                                  Text(
                                    ' ${DateFormat('EEEE').format(DateTime.parse(newTransactins['order_deliery_time']))}, ${DateFormat.jm().format(DateTime.parse(newTransactins['order_deliery_time']))}, ${DateTime.parse(newTransactins['order_deliery_time']).year}',
                                    style: TextStyle(
                                        fontSize: size.height * 0.015,
                                        color: textcolor),
                                  ),
                                ],
                              ),
                              // :Center(
                              //   child: Text('No Data Found'),
                              // ),
                              SizedBox(
                                height: size.height * 0.01,
                              ),
                              Container(
                                height: size.height * 0.11,
                                width: size.width * 0.9,
                                color: Colors.white,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      left: size.width * 0.03,
                                      right: size.width * 0.02,
                                      top: size.height * 0.01,
                                      bottom: size.height * 0.01),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(location),
                                          SizedBox(
                                            width: size.width * 0.02,
                                          ),
                                          Text(
                                            '${newTransactins['client_address']}',
                                            style: TextStyle(
                                              fontSize: size.height * 0.018,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(user),
                                          SizedBox(
                                            width: size.width * 0.02,
                                          ),
                                          Text(
                                            '${newTransactins['client_name']}',
                                            style: TextStyle(
                                                fontSize: size.height * 0.018,
                                                color: textcolor),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(phone),
                                          SizedBox(
                                            width: size.width * 0.02,
                                          ),
                                          Text(
                                            '${newTransactins['client_phone']}',
                                            style: TextStyle(
                                                fontSize: size.height * 0.018,
                                                color: textcolor),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: size.height * 0.01,
                              ),
                              Container(
                                height: size.height * 0.05,
                                width: size.width * 0.9,
                                color: Colors.white,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      left: size.width * 0.03,
                                      right: size.width * 0.02),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          newTransactins[
                                                      'order_delivery_type'] ==
                                                  'L'
                                              ? Image.asset(truck)
                                              : Image.asset(orderpickup),
                                          SizedBox(
                                            width: size.width * 0.025,
                                          ),
                                          newTransactins[
                                                      'order_delivery_type'] ==
                                                  'L'
                                              ? Text(
                                                  'Delivery',
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.015,
                                                      color: textcolor),
                                                )
                                              : Text(
                                                  'Pickup',
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.015,
                                                      color: textcolor),
                                                ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          newTransactins['order_asap_flag'].toString() =="0"
                                              ? Image.asset(
                                                  timer,
                                                  color: textcolor,
                                                )
                                              : 
                                              Text(
                                                  'ASAP',
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.015,
                                                      color: textcolor),
                                                ),
                                          SizedBox(
                                            width: size.width * 0.025,
                                          ),
                                          Text(
                                            newTransactins['formated_time'],
                                            style: TextStyle(
                                                fontSize: size.height * 0.015,
                                                color: textcolor),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          newTransactins['order_payment_method']
                                                      .toString() ==
                                                  'BAR'
                                              ? Image.asset(cashpayment)
                                              : newTransactins[
                                                              'order_payment_method']
                                                          .toString() ==
                                                      'PAYPAL'
                                                  ? Image.asset(card)
                                                  : newTransactins[
                                                                  'order_payment_method']
                                                              .toString() ==
                                                          'PAMPAY'
                                                      ? Image.asset(
                                                          pampay,
                                                          height: size.height *
                                                              0.03,
                                                        )
                                                      : newTransactins[
                                                                      'order_optional_payment_method']
                                                                  .toString() ==
                                                              'PAMPAY'
                                                          ? Image.asset(
                                                              pampay + card)
                                                          : Image.asset(
                                                              pampay +
                                                                  cashpayment,
                                                              height:
                                                                  size.height *
                                                                      0.03),
                                          SizedBox(
                                            width: size.width * 0.025,
                                          ),
                                          newTransactins['order_payment_method']
                                                      .toString() ==
                                                  'BAR'
                                              ? Text(
                                                  'BAR',
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.015,
                                                      color: textcolor),
                                                )
                                              : newTransactins[
                                                              'order_payment_method']
                                                          .toString() ==
                                                      'PAYPAL'
                                                  ? Text(
                                                      'VISA',
                                                      style: TextStyle(
                                                          fontSize:
                                                              size.height *
                                                                  0.015,
                                                          color: textcolor),
                                                    )
                                                  : newTransactins[
                                                                  'order_payment_method']
                                                              .toString() ==
                                                          'PAMPAY'
                                                      ? Text(
                                                          'PAMPAY',
                                                          style: TextStyle(
                                                              fontSize:
                                                                  size.height *
                                                                      0.015,
                                                              color: textcolor),
                                                        )
                                                      : Text(''),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: size.height * 0.01,
                              ),
                              Container(
                                height: size.height * 0.35,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  padding: EdgeInsets.all(0),
                                  itemCount:
                                      newTransactins['order_contents'].length,
                                  itemBuilder: (context, contentIndex) {
                                    return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '${newTransactins['order_contents'][contentIndex]['item_count']}x (${newTransactins['order_contents'][contentIndex]['item_code']}) ${newTransactins['order_contents'][contentIndex]['item_name']}',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                                    color: textcolor),
                                              ),
                                              Text(
                                                ' [${newTransactins['order_contents'][contentIndex]['item_size']}]',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                                    color: textcolor),
                                              ),

                                              // Text(
                                              //   '\$ ${newTransactins['order_contents'][contentIndex]['item_price']}',
                                              //   style: TextStyle(
                                              //       fontSize:
                                              //           size.height *
                                              //               0.018,
                                              //       color: textcolor),
                                              // ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: size.height * 0.005,
                                          ),
                                          newTransactins['order_contents']
                                                          [contentIndex]
                                                      ['item_sauce'] !=
                                                  null
                                              ? Text(
                                                  '+ ${newTransactins['order_contents'][contentIndex]['item_dough_type']}'
                                                      .toString(),
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.018,
                                                      color: textcolor),
                                                )
                                              : SizedBox(
                                                  height: 0,
                                                  width: 0,
                                                ),
                                          SizedBox(
                                            height: size.height * 0.005,
                                          ),
                                          newTransactins['order_contents']
                                                          [contentIndex]
                                                      ['item_sauce'] !=
                                                  null
                                              ? Text(
                                                  '+ ${newTransactins['order_contents'][contentIndex]['item_dressing']}'
                                                      .toString(),
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.018,
                                                      color: textcolor),
                                                )
                                              : SizedBox(
                                                  height: 0,
                                                  width: 0,
                                                ),
                                          SizedBox(
                                            height: size.height * 0.005,
                                          ),
                                          newTransactins['order_contents']
                                                          [contentIndex]
                                                      ['item_sauce'] !=
                                                  null
                                              ? Text(
                                                  '+ ${newTransactins['order_contents'][contentIndex]['item_appetizer']}'
                                                      .toString(),
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.018,
                                                      color: textcolor),
                                                )
                                              : SizedBox(
                                                  height: 0,
                                                  width: 0,
                                                ),
                                          SizedBox(
                                            height: size.height * 0.005,
                                          ),
                                          newTransactins['order_contents']
                                                          [contentIndex]
                                                      ['item_sauce'] !=
                                                  null
                                              ? Text(
                                                  '+ ${newTransactins['order_contents'][contentIndex]['item_sauce']}'
                                                      .toString(),
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.018,
                                                      color: textcolor),
                                                )
                                              : SizedBox(
                                                  height: 0,
                                                  width: 0,
                                                ),
                                          SizedBox(
                                            height: size.height * 0.005,
                                          ),
                                          newTransactins['order_contents']
                                                          [contentIndex]
                                                      ['item_sauce'] !=
                                                  null
                                              ? Text(
                                                  '+ ${newTransactins['order_contents'][contentIndex]['item_dip']}'
                                                      .toString(),
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.018,
                                                      color: textcolor),
                                                )
                                              : SizedBox(
                                                  height: 0,
                                                  width: 0,
                                                ),
                                          SizedBox(
                                            height: size.height * 0.005,
                                          ),
                                          Container(
                                            // padding: EdgeInsets.only(top: 10),
                                            // alignment: Alignment.topLeft,
                                            width: size.width * 0.9,
                                            color: Colors.white,
                                            child:
                                                newTransactins['order_contents']
                                                                [contentIndex]
                                                            ['item_extra']
                                                        .isNotEmpty
                                                    ? ListView.builder(
                                                        physics:
                                                            NeverScrollableScrollPhysics(),
                                                        shrinkWrap: true,
                                                        itemCount: newTransactins[
                                                                        'order_contents']
                                                                    [
                                                                    contentIndex]
                                                                ['item_extra']
                                                            .length,
                                                        itemBuilder:
                                                            (context, index) {
                                                          return Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                '+ ${newTransactins['order_contents'][contentIndex]['item_extra'][index]}',
                                                                style: TextStyle(
                                                                    fontFamily:
                                                                        'Dreglr',
                                                                    color:
                                                                        textcolor),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      )
                                                    : Center(
                                                        child:
                                                            Text("no extras")),
                                          ),
                                          Text(
                                            '${newTransactins['order_contents'][contentIndex]['item_comment']}',
                                            style: TextStyle(
                                                fontFamily: 'Dreglr',
                                                color: textcolor),
                                          ),
                                          Container(
                                            alignment: Alignment.bottomRight,
                                            child: Text(
                                              '€ ${newTransactins['order_contents'][contentIndex]['item_price']}',
                                              style: TextStyle(
                                                  fontFamily: 'Dreglr',
                                                  color: textcolor),
                                            ),
                                          ),
                                          Divider()
                                        ]);
                                  },
                                ),
                              ),
                              Container(
                                height: size.height * 0.18,
                                width: size.width,
                                color: Colors.white,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: size.width * 0.03,
                                    right: size.width * 0.02,
                                    top: size.height * 0.01,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        'Payment summary',
                                        style: TextStyle(
                                            fontSize: size.height * 0.018),
                                      ),
                                      SizedBox(
                                        height: size.height * 0.015,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Subtotal',
                                            style: TextStyle(
                                              fontSize: size.height * 0.018,
                                              color: textcolor,
                                            ),
                                          ),
                                          Text(
                                            '\€ ${newTransactins['order_price']}',
                                            style: TextStyle(
                                              fontSize: size.height * 0.018,
                                              color: textcolor,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Discount',
                                            style: TextStyle(
                                                fontSize: size.height * 0.018,
                                                color: textcolor,
                                                fontFamily: 'Dreglr'),
                                          ),
                                          newTransactins['order_discount_2_amount']
                                                      .length >
                                                  0
                                              ? Text(
                                                  '\€ ${newTransactins['order_discount_2_amount']}',
                                                  style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                                    color: textcolor,
                                                  ),
                                                )
                                              : newTransactins[
                                                              'order_discount_1_amount']
                                                          .length >
                                                      0
                                                  ? Text(
                                                      '\€ ${newTransactins['order_discount_1_amount']}',
                                                      style: TextStyle(
                                                        fontSize:
                                                            size.height * 0.018,
                                                        color: textcolor,
                                                      ),
                                                    )
                                                  : Text(''),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Delivery Charges',
                                            style: TextStyle(
                                              fontSize: size.height * 0.018,
                                              color: textcolor,
                                            ),
                                          ),
                                          newTransactins[
                                                      'order_delivery_type'] ==
                                                  'L'
                                              ? Text(
                                                  '\€ ${newTransactins['delivery_charge']}',
                                                  style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                                    color: textcolor,
                                                  ),
                                                )
                                              : Text(''),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Total',
                                            style: TextStyle(
                                                fontSize: size.height * 0.023,
                                                color: textcolor,
                                                fontFamily: "Dbold"),
                                          ),
                                          Text(
                                            '\€ ${newTransactins['order_final_price']}',
                                            style: TextStyle(
                                              fontSize: size.height * 0.023,
                                              fontFamily: 'Dbold',
                                              color: textcolor,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: size.width * 0.03,
                                            right: size.width * 0.02),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '',
                                              style: TextStyle(
                                                  fontSize: size.height * 0.018,
                                                  fontFamily: 'Dbold'),
                                            ),
                                            newTransactins[
                                                        'order_optional_payment_method'] ==
                                                    'BAR'
                                                ? Text(
                                                    '\€ ${newTransactins['remains_to_pay']}',
                                                    style: TextStyle(
                                                        fontSize:
                                                            size.height * 0.018,
                                                        fontFamily: "DbOld",
                                                        color: textcolor),
                                                  )
                                                : Text(''),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              newTransactins['order_asap_flag'] == '0'
                                  ? Container(
                                      height: size.height * 0.1,
                                      width: size.width,
                                      child: ListView.builder(
                                          itemCount: timeData.length,
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: ((context, index) {
                                            return Padding(
                                              padding: EdgeInsets.only(
                                                  left: size.width * 0.02),
                                              child: Row(
                                                children: [
                                                  ElevatedButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        setSte(() {
                                                          time = timeData[index]
                                                              .toString()
                                                              .split(" ")[0];
                                                          selectedIndex = index;
                                                        });
                                                      });
                                                    },
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          timeData[index],
                                                          style: TextStyle(
                                                              fontSize:
                                                                  size.height *
                                                                      0.015,
                                                              fontFamily:
                                                                  'Dbold',
                                                              color:
                                                                  Colors.white),
                                                        ),
                                                      ],
                                                    ),
                                                    style: ButtonStyle(
                                                        backgroundColor: MaterialStateProperty
                                                            .all(selectedIndex ==
                                                                    index
                                                                ? Color(
                                                                    0xffD70F64)
                                                                : Color(0xffD70F64)
                                                                    .withOpacity(
                                                                        0.3))),
                                                  )
                                                ],
                                              ),
                                            );
                                          })),
                                    )
                                  : SizedBox(
                                      height: 0,
                                      width: 0,
                                    ),
                              Center(
                                child: Container(
                                  height: size.height * 0.05,
                                  width: size.width * 0.6,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) => PrintOrderScreen(
                                                  newTransactins:
                                                      newTransactins,
                                                  time: time)));
                                      orderStatusChanged('Received',
                                          newTransactins['order_id']);
                                    },
                                    child: Text('Confirm'),
                                    style: ButtonStyle(
                                        backgroundColor:
                                            MaterialStateProperty.all(
                                                Color(0xffD70F64))),
                                  ),
                                ),
                              )
                            ]),
                      )),
                ],
              ),
            );
          });
        });
  }
}
