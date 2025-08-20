import 'package:flutter/material.dart';

import '../../../Constants/colors.dart';
import '../../../Constants/images.dart';
import '../../../appprovider/appProvider.dart';

class RecentOrdersScreen extends StatefulWidget {
  RecentOrdersScreen({Key? key}) : super(key: key);

  @override
  State<RecentOrdersScreen> createState() => _RecentOrdersScreenState();
}

class _RecentOrdersScreenState extends State<RecentOrdersScreen> {
  DateTime? dateTime;
  @override
  void initState() {
    dateTime = DateTime.now();
    // TODO: implement initState
    super.initState();
    getData();
  }

  List<dynamic>? pendinOrder;
  getData() async {
    pendinOrder = await ApiRepo().fetchApiListOrder(
      '',
    );
    setState(() {});
    // print("============================================");
    // print(pendinOrder);
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
   return pendinOrder != null
        ? Container(
          height: size.height * 0.45,
          width: size.width,
          color: textcolor.withOpacity(0.1),
          child: Padding(
            padding: EdgeInsets.only(
                left: size.width * 0.04,
                right: size.width * 0.04,
                top: size.height * 0.01),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recent',
                  style: TextStyle(fontSize: size.height * 0.015),
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),
                pendinOrder!.length > 0
                    ? Expanded(
                      child: Container(
                          // height: size.height * 0.73,
                          child: ScrollConfiguration(
                            behavior: const ScrollBehavior(),
                            child: GlowingOverscrollIndicator(
                              color: textcolor,
                              axisDirection: AxisDirection.down,
                              child: ListView.builder(
                                  itemCount: pendinOrder!.length,
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      onTap: () {
                                        // Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (_) =>
                                        //              NewOrderDetailScreen(newTransactins: newTransactins![index],)));
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            top: size.height * 0.02),
                                        child: Stack(
                                          children: [
                                            Container(
                                                height: size.height * 0.055,
                                                width: size.width,
                                                decoration: BoxDecoration(
                                                  color: textcolor,
                                                  borderRadius:
                                                      const BorderRadius
                                                          .only(
                                                    topLeft:
                                                        Radius.circular(10),
                                                    topRight:
                                                        Radius.circular(10),
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          size.width * 0.02,
                                                      right:
                                                          size.width * 0.02,
                                                      bottom: size.height *
                                                          0.01),
                                                  child: Row(
                                                    children: [
                                                      Image.asset(neworder),
                                                      SizedBox(
                                                        width: size.width *
                                                            0.02,
                                                      ),
                                                      Text(
                                                        dateTime!
                                                                    .difference(DateTime.parse(pendinOrder![index]
                                                                        [
                                                                        'order_time']))
                                                                    .toString()
                                                                    .split(
                                                                        ':')[0] ==
                                                                "0"
                                                            ? dateTime!.difference(DateTime.parse(pendinOrder![index]['order_time'])).toString().split(':')[1] == "0"
                                                                ? 'Deliverd ${dateTime!.difference(DateTime.parse(pendinOrder![index]['order_time'])).toString().split(':')[2].split(".")[0]} sec ago'
                                                                : 'Deliverd ${dateTime!.difference(DateTime.parse(pendinOrder![index]['order_time'])).toString().split(':')[1]} mints ago'
                                                            : 'Deliverd ${dateTime!.difference(DateTime.parse(pendinOrder![index]['order_time'])).toString().split(':')[0]} hours ago',
                                                        style: TextStyle(
                                                            color: Colors
                                                                .white),
                                                      ),
                                                      const Spacer(),
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                              timer),
                                                          SizedBox(
                                                            width:
                                                                size.width *
                                                                    0.02,
                                                          ),
                                                          Text(
                                                            '${dateTime!.difference(DateTime.parse(pendinOrder![index]['order_deliery_time'])).toString().split(":")[0]}:${dateTime!.difference(DateTime.parse(pendinOrder![index]['order_deliery_time'])).toString().split(":")[1]}',
                                                            style: const TextStyle(
                                                                color: Colors
                                                                    .white),
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                )),
                                            Container(
                                              margin: EdgeInsets.only(
                                                  top: size.height * 0.04),
                                              // height: size.height * 0.135,
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              child: Padding(
                                                padding: EdgeInsets.only(
                                                    top: size.height * 0.03,
                                                    left: size.width * 0.03,
                                                    right:
                                                        size.width * 0.03),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Image.asset(
                                                            location),
                                                        SizedBox(
                                                          width:
                                                              size.width *
                                                                  0.02,
                                                        ),
                                                        Text(
                                                          "${pendinOrder![index]['client_address']}",
                                                          style:
                                                              const TextStyle(),
                                                        )
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: size.height *
                                                          0.01,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Image.asset(user),
                                                        SizedBox(
                                                          width:
                                                              size.width *
                                                                  0.02,
                                                        ),
                                                        SizedBox(
                                                          height:
                                                              size.height *
                                                                  0.01,
                                                        ),
                                                        Text(
                                                          "${pendinOrder![index]['client_name']}",
                                                          style: TextStyle(
                                                              color:
                                                                  textcolor,
                                                              fontSize: size
                                                                      .height *
                                                                  0.015),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: size.height *
                                                          0.01,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Text(
                                                          "${pendinOrder![index]['order_contents']['item_count']}x  ${pendinOrder![index]['order_contents']['item_name']}",
                                                          style: TextStyle(
                                                              color:
                                                                  textcolor,
                                                              fontSize: size
                                                                      .height *
                                                                  0.015),
                                                        ),
                                                        const Spacer(),
                                                        Row(
                                                          children: [
                                                            Text(
                                                              'Payed by ${pendinOrder![index]['order_payment_method']}',
                                                              style: TextStyle(
                                                                  color:
                                                                      textcolor,
                                                                  fontSize:
                                                                      size.height *
                                                                          0.015),
                                                            ),
                                                            SizedBox(
                                                              width:
                                                                  size.width *
                                                                      0.03,
                                                            ),
                                                            Image.asset(
                                                                card)
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        SizedBox(
                                                          height:
                                                              size.height *
                                                                  0.01,
                                                        ),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Text(
                                                              'Total',
                                                              style: TextStyle(
                                                                  color:
                                                                      textcolor),
                                                            ),
                                                            SizedBox(
                                                              width:
                                                                  size.width *
                                                                      0.02,
                                                            ),
                                                            Text(
                                                              '${pendinOrder![index]['order_price']}',
                                                              style: TextStyle(
                                                                  color:
                                                                      themecolor),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          height: 50,
                                                          width: size.width,
                                                          // color: Colors.red,
                                                          child:
                                                          // compeletedOrder![
                                                          //                   index]
                                                          //               [
                                                          //               'order_contents']
                                                          //           [
                                                          //           'item_extra'].length<0?
                                                                     ListView.builder(
                                                            itemCount: pendinOrder![
                                                                            index]
                                                                        [
                                                                        'order_contents']
                                                                    [
                                                                    'item_extra'].length
                                                                ,
                                                            itemBuilder:
                                                                (context,
                                                                    extrasIndex) {
                                                              return Column(
                                                                crossAxisAlignment:CrossAxisAlignment.start,
                                                                children: [
                                                                 Row(children: [
                                                                    Icon(
                                                                    Icons
                                                                        .add,
                                                                    color:
                                                                        textcolor,
                                                                    size: size.height *
                                                                        0.022,
                                                                  ),
                                                                  
                                                                  Text(
                                                                    
                                                                    '${pendinOrder![
                                                                          index]
                                                                      [
                                                                      'order_contents']
                                                                  [
                                                                  'item_extra'][extrasIndex]}',
                                                                  
                                                                    style: TextStyle(
                                                                        color:
                                                                            textcolor,
                                                                        fontSize:
                                                                            size.height * 0.015),
                                                                  ),
                                                                 ],)
                                                                ],
                                                              );
                                                            },
                                                          )
                                                          // :const Text("No Extras found"),
                                                        )
                                                       
                                                      ],
                                                    ),
                                                    // Row(
                                                    //   children: [
                                                    // Padding(
                                                    //   padding: EdgeInsets.only(
                                                    //       left: size.width * 0.032),
                                                    //   child: Row(
                                                    //     children: [
                                                    //       Icon(
                                                    //         Icons.add,
                                                    //         color: textcolor,
                                                    //         size:
                                                    //             size.height * 0.022,
                                                    //       ),
                                                    //       Text(
                                                    //         'Mayo (.5), Fries()',
                                                    //         style: TextStyle(
                                                    //             color: textcolor,
                                                    //             fontSize:
                                                    //                 size.height *
                                                    //                     0.015),
                                                    //       )
                                                    //     ],
                                                    //   ),
                                                    // ),
                              
                                                    //   ],
                                                    // )
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                            ),
                          ),
                        ),
                    )
                    : Center(
                        child: Text("No data found"),
                      )
              ],
            ),
          ),
        )
        : Center(child: CircularProgressIndicator(
      color: themecolor,
        ));
  }
  
  
}