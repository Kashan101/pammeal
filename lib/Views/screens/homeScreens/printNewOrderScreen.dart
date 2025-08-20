// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:pammeal/Models/itemExtra.dart';
// import 'package:pammeal/Models/pdfInvoiceApi.dart';
// import 'package:pammeal/Models/pdfapi.dart';
// import '../../../Constants/colors.dart';
// import '../../../Constants/images.dart';
// import '../../../Models/customer.dart';
// import '../../../Models/invoice.dart';
// import '../../../Models/supplier.dart';
// import '../../../appprovider/appProvider.dart';

// class PrintNewOrderScreen extends StatefulWidget {
//   PrintNewOrderScreen({Key? key, })
//       : super(key: key);
//   // var newTransation;
//   @override
//   State<PrintNewOrderScreen> createState() => _PrintNewOrderScreenState();
// }

// class _PrintNewOrderScreenState extends State<PrintNewOrderScreen> {
//   DateTime? dateTime;
//   String? dateFormat ;

//   @override
//   void initState() {
//     dateTime = DateTime.now();
//    dateFormat = DateFormat('EEE, MMM d' 'YYYY').format(dateTime!);
//     super.initState();
//     // getData();
//   }

//   getData(String orderId, String orderTime) async {
//     var timeExtent = await ApiRepo().fetchOrderTimeExtent(orderTime, orderId);
//     if (timeExtent != null) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("${timeExtent['details']}")));
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//           content: Text("Something went wrong. Try again later")));
//     }

//     setState(() {});
//     print("============================================");
//     print(timeExtent);
//   }

//   int timeExtend = 0;
//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//     return Scaffold(
//       backgroundColor: bckgrnclr,
//       appBar: AppBar(
//         backgroundColor: themecolor,
//         leading: InkWell(
//             onTap: () {
//               Navigator.pop(context);
//             },
//             child: Icon(
//               Icons.arrow_back_ios,
//               color: Colors.white,
//             )),
//         centerTitle: true,
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               splshimge,
//               height: size.height * 0.05,
//             ),
//             SizedBox(
//               width: size.width * 0.02,
//             ),
//             Text(
//               'PamMeal',
//               style: TextStyle(fontSize: size.height * 0.02),
//             ),
//           ],
//         ),
//         actions: [Image.asset(notfiction)],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.only(
//               left: size.width * 0.04,
//               right: size.width * 0.04,
//               top: size.height * 0.025),
//           child: Center(
//             child: Column(
//               children: [
//                 Container(
//                   height: size.height * 0.12,
//                   width: size.width * 0.9,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(10),
//                       topRight: Radius.circular(10),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                         left: size.width * 0.03,
//                         right: size.width * 0.02,
//                         top: size.height * 0.015),
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'New order received!',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.015,
//                                   color: themecolor),
//                             ),
//                             InkWell(
//                               onTap: () async {

//                     final invoice = Invoice(
//                       supplier: Supplier(
//                         // imge: logopdf,
//                         // name: '',

//                         address: 'Hertner strasse 30a, Recklinghausen',
//                         paymentInfo: 'https://paypal.me/sarahfieldzz',
//                         phone: 'phone: 02361-13064',
//                       ),
//                       customer: Customer(
//                         orderPayWith: '${widget.newTransation['order_pay_with']}',
//                         orderDelieryTime: '${widget.newTransation['order_deliery_time']}',

//                         orderPaymentMethod: '${widget.newTransation['order_payment_method']}',
//                         clientName: '${widget.newTransation['client_name']}',
//                         clientAddress: '${widget.newTransation['client_address']}',
//                         clientPhone: '${widget.newTransation['client_phone']}'
//                       ),

//                       info: InvoiceInfo(
//                         orderDelieryTime: DateFormat.yMd().add_jm().format(DateTime.now()).toString(),

//                         // ${widget.newTransation['order_deliery_time']}',
//                       orderId: '${widget.newTransation['order_id']}',
//                       ),
//                       items: [
//                         InvoiceItem(
//                         itemName: '${widget.newTransation['order_contents']['item_name']}',
//                         itemCount: '${widget.newTransation['order_contents']['item_count']}',
//                         itemPrice: ' ${widget.newTransation['order_contents']['item_price']}',
//                         itemSize: ' ${widget.newTransation['order_contents']['item_size']}',
//                         ),
//                         //  InvoiceItem(
//                         // itemName: '${widget.newTransation['order_contents']['item_name']}',
//                         // itemCount: '${widget.newTransation['order_contents']['item_count']}',
//                         // itemPrice: ' ${widget.newTransation['order_contents']['item_price']}',
//                         // itemSize: ' ${widget.newTransation['order_contents']['item_size']}'

//                         // ),
//                         //  InvoiceItem(
//                         // itemName: '${widget.newTransation['order_contents']['item_name']}',
//                         // itemCount: '${widget.newTransation['order_contents']['item_count']}',
//                         // itemPrice: ' ${widget.newTransation['order_contents']['item_price']}'

//                         // ),
//                         //  InvoiceItem(
//                         // itemName: '${widget.newTransation['order_contents']['item_name']}',
//                         // itemCount: '${widget.newTransation['order_contents']['item_count']}',
//                         // itemPrice: ' ${widget.newTransation['order_contents']['item_price']}'

//                         // ),
//                         //  InvoiceItem(
//                         // itemName: '${widget.newTransation['order_contents']['item_name']}',
//                         // itemCount: '${widget.newTransation['order_contents']['item_count']}',
//                         // itemPrice: ' ${widget.newTransation['order_contents']['item_price']}'

//                         // ),
//                         //  InvoiceItem(
//                         // itemName: '${widget.newTransation['order_contents']['item_name']}',
//                         // itemCount: '${widget.newTransation['order_contents']['item_count']}',
//                         // itemPrice: ' ${widget.newTransation['order_contents']['item_price']}'

//                         // ),
//                         //  InvoiceItem(
//                         // itemName: '${widget.newTransation['order_contents']['item_name']}',
//                         // itemCount: '${widget.newTransation['order_contents']['item_count']}',
//                         // itemPrice: ' ${widget.newTransation['order_contents']['item_price']}'

//                         // ),
//                       ], itemExtra: [
//                         Extra(itemExtra: [])
//                       ],
//                     );

//                     final pdfFile = await PdfInvoiceApi.generate(invoice);

//                     // print(invoice.items.length);
//                     // print(invoice.items[0].itemPrice);
//                     // print(invoice.items[1].itemPrice);
//                     PdfApi.openFile(pdfFile);
//                               },
//                               child: Container(
//                                 height: size.height * 0.045,
//                                 width: size.width * 0.2,
//                                 decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10),
//                                     color: themecolor.withOpacity(0.2)),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Image.asset(printer),
//                                     SizedBox(
//                                       width: size.width * 0.01,
//                                     ),
//                                     Text(
//                                       'Print',
//                                       style: TextStyle(
//                                           fontSize: size.height * 0.02,
//                                           color: themecolor),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: size.height * 0.025,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               '#${widget.newTransation['order_id']}',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.015,
//                               ),
//                             ),
//                             Text(

//                               'Received,${DateFormat('EEEE').format(DateTime.parse(widget.newTransation['order_deliery_time']))}, ${DateFormat.jm().format(DateTime.parse(widget.newTransation['order_deliery_time']))}, ${DateTime.parse(widget.newTransation['order_deliery_time']).year}',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.015,
//                                   color: textcolor),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: size.height * 0.01,
//                 ),
//                 Container(
//                   height: size.height * 0.11,
//                   width: size.width * 0.9,
//                   color: Colors.white,
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                         left: size.width * 0.03,
//                         right: size.width * 0.02,
//                         top: size.height * 0.01,
//                         bottom: size.height * 0.01),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Row(
//                           children: [
//                             Image.asset(location),
//                             SizedBox(
//                               width: size.width * 0.02,
//                             ),
//                             Text(
//                               '${widget.newTransation['client_address']}',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.018,
//                               ),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           children: [
//                             Image.asset(user),
//                             SizedBox(
//                               width: size.width * 0.02,
//                             ),
//                             Text(
//                               '${widget.newTransation['client_name']}',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.018,
//                                   color: textcolor),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           children: [
//                             Image.asset(phone),
//                             SizedBox(
//                               width: size.width * 0.02,
//                             ),
//                             Text(
//                               '${widget.newTransation['client_phone']}',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.018,
//                                   color: textcolor),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: size.height * 0.01,
//                 ),
//                 Container(
//                   height: size.height * 0.05,
//                   width: size.width * 0.9,
//                   color: Colors.white,
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                         left: size.width * 0.03, right: size.width * 0.02),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             Image.asset(truck),
//                             SizedBox(
//                               width: size.width * 0.025,
//                             ),
//                             Text(
//                               'Delivery',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.015,
//                                   color: textcolor),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           children: [
//                             Image.asset(
//                               timer,
//                               color: textcolor,
//                             ),
//                             SizedBox(
//                               width: size.width * 0.025,
//                             ),
//                             Text(
//                               'Asap',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.015,
//                                   color: textcolor),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           children: [
//                             Image.asset(card),
//                             SizedBox(
//                               width: size.width * 0.025,
//                             ),
//                             Text(
//                               'Visa',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.015,
//                                   color: textcolor),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: size.height * 0.01,
//                 ),
//                 Container(
//                   height: size.height * 0.2,
//                   width: size.width * 0.9,
//                   color: Colors.white,
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                       left: size.width * 0.03,
//                       right: size.width * 0.02,
//                       top: size.height * 0.02,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Order details',
//                           style: TextStyle(fontSize: size.height * 0.018),
//                         ),
//                         SizedBox(
//                           height: size.height * 0.015,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               '${widget.newTransation['order_contents']['item_name']}',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.018,
//                                   color: textcolor),
//                             ),
//                             Text(
//                               '\$ ${widget.newTransation['order_contents']['item_price']}',
//                               style: TextStyle(
//                                   fontSize: size.height * 0.018,
//                                   color: textcolor),
//                             ),
//                           ],
//                         ),
//                         Padding(
//                           padding: EdgeInsets.only(left: size.width * 0.045),
//                           child: Text(
//                             '${widget.newTransation['order_contents']['item_extra']}',
//                             style: TextStyle(
//                                 fontSize: size.height * 0.012,
//                                 color: textcolor),
//                           ),
//                         ),
//                         Divider(
//                           thickness: 1,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: size.height * 0.01),
//                 Container(
//                   height: size.height * 0.15,
//                   width: size.width,
//                   color: Colors.white,
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                         left: size.width * 0.03,
//                         right: size.width * 0.02,
//                         top: size.height * 0.01,
//                         bottom: size.height * 0.01),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Text(
//                           'Payment summary',
//                           style: TextStyle(fontSize: size.height * 0.018),
//                         ),
//                         SizedBox(
//                           height: size.height * 0.015,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Subtotal',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.018,
//                                 color: textcolor,
//                               ),
//                             ),
//                             Text(
//                               '\$ ${widget.newTransation['order_contents']['item_price']}',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.018,
//                                 color: textcolor,
//                               ),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Tax',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.018,
//                                 color: textcolor,
//                               ),
//                             ),
//                             Text(
//                               '\$ 0.00',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.018,
//                                 color: textcolor,
//                               ),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Delivery Charges',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.018,
//                                 color: textcolor,
//                               ),
//                             ),
//                             Text(
//                               '\$ 0.00',
//                               style: TextStyle(
//                                 fontSize: size.height * 0.018,
//                                 color: textcolor,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: size.height * 0.01,
//                 ),
//                 Container(
//                   height: size.height * 0.05,
//                   width: size.width * 0.9,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       bottomLeft: Radius.circular(10),
//                       bottomRight: Radius.circular(10),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                         left: size.width * 0.03, right: size.width * 0.02),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           'Total',
//                           style: TextStyle(
//                             fontSize: size.height * 0.018,
//                           ),
//                         ),
//                         Text(
//                           '\$ ${widget.newTransation['order_contents']['item_price']}',
//                           style: TextStyle(
//                               fontSize: size.height * 0.018, color: textcolor),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: size.height * 0.03,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         setState(() {
//                           if (timeExtend > 0) {
//                             timeExtend -= 5;
//                           }
//                           // getData(widget.newTransation['order_id'],);
//                         });
//                       },
//                       child: Container(
//                         height: size.height * 0.05,
//                         width: size.width * 0.28,
//                         decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(10),
//                             color: themecolor.withOpacity(0.2)),
//                         child: Padding(
//                           padding: EdgeInsets.only(
//                               left: size.width * 0.02,
//                               right: size.width * 0.03),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Padding(
//                                 padding: EdgeInsets.only(bottom: 30),
//                                 child: Icon(
//                                   Icons.minimize,
//                                   color: themecolor,
//                                 ),
//                               ),
//                               Text(
//                                 '5:00 min',
//                                 style: TextStyle(
//                                     fontSize: size.height * 0.02,
//                                     color: themecolor),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     Column(
//                       children: [
//                         Text(
//                           dateTime!
//                                       .difference(DateTime.parse(widget
//                                           .newTransation['order_deliery_time']))
//                                       .toString()
//                                       .split(':')[0] ==
//                                   "0"
//                               ? dateTime!
//                                           .difference(DateTime.parse(
//                                               widget.newTransation[
//                                                   'order_deliery_time']))
//                                           .toString()
//                                           .split(':')[1] ==
//                                       "0"
//                                   ? '${dateTime!.difference(DateTime.parse(widget.newTransation['order_deliery_time'])).toString().split(':')[2].split(".")[0]}s'
//                                   : ' ${int.parse(dateTime!.difference(DateTime.parse(widget.newTransation['order_deliery_time'])).toString().split(':')[1]) + timeExtend}m'
//                               : ' ${dateTime!.difference(DateTime.parse(widget.newTransation['order_deliery_time'])).toString().split(':')[0]}h + $timeExtend m',
//                           style: TextStyle(fontSize: size.height * 0.03),
//                         ),
//                         Text(
//                           'Delivery time',
//                           style: TextStyle(
//                             fontSize: size.height * 0.018,
//                             color: textcolor,
//                           ),
//                         )
//                       ],
//                     ),
//                     InkWell(
//                       onTap: () {
//                         setState(() {
//                           timeExtend += 5;
//                         });
//                       },
//                       child: Container(
//                         height: size.height * 0.05,
//                         width: size.width * 0.28,
//                         decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(10),
//                             color: themecolor.withOpacity(0.2)),
//                         child: Padding(
//                           padding: EdgeInsets.only(
//                               left: size.width * 0.02,
//                               right: size.width * 0.03),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Icon(
//                                 Icons.add,
//                                 color: themecolor,
//                               ),
//                               Text(
//                                 '5:00 min',
//                                 style: TextStyle(
//                                     fontSize: size.height * 0.02,
//                                     color: themecolor),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: size.height * 0.03,
//                 ),
//                 Container(
//                   child: ElevatedButton(
//                     onPressed: () {},
//                     style: ButtonStyle(
//                         shape: MaterialStateProperty.all(RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                         backgroundColor: MaterialStateProperty.all(themecolor)),
//                     child: Center(child: Text('Confirm')),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   calcualteTime() {}
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pammeal/Models/customer.dart';
import 'package:pammeal/Models/invoice.dart';
import 'package:pammeal/Models/invoice_data.dart';
import 'package:pammeal/Models/itemExtra.dart';
import 'package:pammeal/Models/pdfInvoiceApi.dart';
import 'package:pammeal/Models/pdfapi.dart';
import 'package:pammeal/Models/supplier.dart';
import 'package:pammeal/Views/screens/homeScreens/printNewOrderScreen.dart';
import 'package:steps_indicator/steps_indicator.dart';
import 'package:sunmi_printer_plus/core/sunmi/sunmi_printer.dart';
import 'package:sunmi_printer_plus/sunmi_printer_plus.dart';

import '../../../Constants/colors.dart';
import '../../../Constants/images.dart';
import '../../../appprovider/appProvider.dart';

class PrintOrderScreen extends StatefulWidget {
  PrintOrderScreen({Key? key, required this.newTransactins, required this.time})
      : super(key: key);
  final dynamic newTransactins;
  final String? time;
  @override
  State<PrintOrderScreen> createState() => _PrintOrderScreenState();
}

DateTime? dateTime;
DateFormat? dateFormat = DateFormat('yyy-MM-dd');

class _PrintOrderScreenState extends State<PrintOrderScreen> {
  bool isThemeclr = false;
  int isIndex = 0;
  @override
  void initState() {
    dateTime = DateTime.now();
    super.initState();
    // print(widget.newTransactins);
// print(widget.newTransactins['order_contents']["item_extra"]);
// orderTimeExtent('OI8B8G');
  }

  var ReduceTime;
  orderTimeReduce(String orderId) async {
    ReduceTime = await ApiRepo().fetchOrderReduceTime(orderId);
    setState(() {});
  }

  var timeExtent;
  orderTimeExtent(String orderId) async {
    timeExtent = await ApiRepo().fetchOrderTimeExtent(orderId);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: bckgrnclr,
        appBar: AppBar(
          backgroundColor: themecolor,
          leading: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
              )),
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
                'PamMeal',
                style: TextStyle(fontSize: size.height * 0.02),
              ),
            ],
          ),
          actions: [Image.asset(notfiction)],
        ),
        body: widget.newTransactins != null
            ? SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: size.height * 0.77,
                      child: Padding(
                        padding: EdgeInsets.only(
                            left: size.width * 0.04,
                            right: size.width * 0.04,
                            top: size.height * 0.025),
                        child: ListView(
                          padding: EdgeInsets.all(0),
                          children: [
                            widget.newTransactins!.length > 0
                                ? Column(
                                    children: [
                                      StepsIndicator(
                                        selectedStep: widget.newTransactins[
                                                    'order_status'] ==
                                                "Completed"
                                            ? 3
                                            : widget.newTransactins[
                                                        'order_status'] ==
                                                    "Prepare"
                                                ? 2
                                                : 0,
                                        nbSteps: 3,
                                        doneStepSize: size.height * 0.025,
                                        selectedStepSize: size.height * 0.025,
                                        unselectedStepSize: size.height * 0.025,
                                        doneLineColor: themecolor,
                                        doneStepColor: themecolor,
                                        doneLineThickness: 5,
                                        undoneLineThickness: 5,
                                        undoneLineColor:
                                            Colors.grey.withOpacity(0.2),
                                        selectedStepColorIn: themecolor,
                                        selectedStepColorOut: themecolor,
                                        unselectedStepColorIn:
                                            textcolor.withOpacity(0.2),
                                        unselectedStepColorOut:
                                            textcolor.withOpacity(0.2),
                                        lineLength: size.width * 0.35,
                                        lineLengthCustomStep: [
                                          StepsIndicatorCustomLine(
                                              nbStep: 4, length: 105)
                                        ],
                                        enableLineAnimation: true,
                                        enableStepAnimation: true,
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                          left: size.width * 0.03,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'New',
                                              style: TextStyle(
                                                  fontSize: size.height * 0.018,
                                                  fontFamily: "Dbold",
                                                  color: widget.newTransactins[
                                                              'order_status'] ==
                                                          "Received"
                                                      ? themecolor
                                                      : textcolor),
                                            ),
                                            Text('Preparing',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                                    fontFamily: "Dbold",
                                                    color: widget.newTransactins[
                                                                'order_status'] ==
                                                            "Prepare"
                                                        ? themecolor
                                                        : textcolor)),
                                            Text('Completed',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                                    fontFamily: "Dbold",
                                                    color: widget.newTransactins[
                                                                'order_status'] ==
                                                            "Completed"
                                                        ? themecolor
                                                        : textcolor)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                : Text('No data FOund'),
                            SizedBox(
                              height: size.height * 0.02,
                            ),
                            Container(
                              height: size.height * 0.17,
                              width: size.width * 0.9,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.only(
                                    left: size.width * 0.03,
                                    right: size.width * 0.02,
                                    top: size.height * 0.01),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      widget.newTransactins['formated_time']
                                          .toString(),
                                      style: TextStyle(
                                          fontSize: size.height * 0.024,
                                          fontFamily: "Dbold"),
                                    ),
                                    Text(
                                      'Delivery Time',
                                      style: TextStyle(
                                          fontSize: size.height * 0.022,
                                          fontFamily: "Dbold",
                                          color: textcolor),
                                    ),
                                    SizedBox(
                                      height: size.height * 0.01,
                                    ),
                                    widget.time != null
                                        ? Text('Extra Time:+${widget.time}',style: TextStyle(
                                          fontFamily: 'Dbold',
                                          fontSize: size.height*0.022,
                                        ),)
                                        : Text('Extra Time:0',style: TextStyle(
                                          fontFamily: 'Dbold',
                                          fontSize: size.height*0.022,
                                        ),),
                                    SizedBox(
                                      height: size.height * 0.01,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '#${widget.newTransactins['order_id']}',
                                          style: TextStyle(
                                            fontSize: size.height * 0.022,
                                            fontFamily: 'Dbold'
                                          ),
                                        ),
                                        Text(
                                          widget.newTransactins['order_deliery_time'],
                                          style: TextStyle(
                                              fontSize: size.height * 0.022,
                                              fontFamily: "Dbold",
                                              color: textcolor),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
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
                                          '${widget.newTransactins['client_address']}',
                                          style: TextStyle(
                                            fontSize: size.height * 0.022,
                                            fontFamily: 'Dbold'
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
                                          '${widget.newTransactins['client_name']}',
                                          style: TextStyle(
                                              fontSize: size.height * 0.022,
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
                                          '${widget.newTransactins['client_phone']}',
                                          style: TextStyle(
                                              fontSize: size.height * 0.022,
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
                                        widget.newTransactins[
                                                    'order_delivery_type'] ==
                                                'L'
                                            ? Image.asset(truck)
                                            : Image.asset(orderpickup),
                                        SizedBox(
                                          width: size.width * 0.025,
                                        ),
                                        widget.newTransactins[
                                                    'order_delivery_type'] ==
                                                'L'
                                            ? Text(
                                                'Delivery',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                            fontFamily: 'Dbold',

                                                    color: textcolor),
                                              )
                                            : Text(
                                                'Pickup',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                            fontFamily: 'Dbold',

                                                    color: textcolor),
                                              ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                         widget.newTransactins[
                                                    'order_asap_flag'].toString() =='0'
                                            ? Image.asset(
                                          timer,
                                          color: textcolor,
                                        ): 
                                        Text(
                                                'ASAP',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                            fontFamily: 'Dbold',

                                                    color: textcolor),
                                              ),
                                        SizedBox(
                                          width: size.width * 0.025,
                                        ),
                                        
                                             Text(
                                                widget.newTransactins[
                                                        'formated_time']
                                                    .toString(),
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.02,
                                                        fontFamily: "Dbold",
                                                    color: textcolor),
                                              ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        widget.newTransactins[
                                                        'order_payment_method']
                                                    .toString() ==
                                                'BAR'
                                            ? Image.asset(cashpayment)
                                            : widget.newTransactins[
                                                            'order_payment_method']
                                                        .toString() ==
                                                    'PAYPAL'
                                                ? Image.asset(card)
                                                : widget.newTransactins[
                                                                'order_payment_method']
                                                            .toString() ==
                                                        'PAMPAY'
                                                    ? Image.asset(
                                                        pampay,
                                                        height:
                                                            size.height * 0.03,
                                                      )
                                                    : widget.newTransactins[
                                                                    'order_optional_payment_method']
                                                                .toString() ==
                                                            'PAMPAY'
                                                        ? Image.asset(
                                                            pampay + card)
                                                        : Image.asset(pampay +
                                                            cashpayment),
                                        SizedBox(
                                          width: size.width * 0.025,
                                        ),
                                        widget.newTransactins[
                                                        'order_payment_method']
                                                    .toString() ==
                                                'BAR'
                                            ? Text(
                                                'BAR',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.018,
                                            fontFamily: 'Dbold',

                                                    color: textcolor),
                                              )
                                            : widget.newTransactins[
                                                            'order_payment_method']
                                                        .toString() ==
                                                    'PAYPAL'
                                                ? Text(
                                                    'VISA',
                                                    style: TextStyle(
                                                        fontSize:
                                                            size.height * 0.018,
                                            fontFamily: 'Dbold',

                                                        color: textcolor),
                                                  )
                                                : widget.newTransactins[
                                                                'order_payment_method']
                                                            .toString() ==
                                                        'PAMPAY'
                                                    ? Text(
                                                        'PAMPAY',
                                                        style: TextStyle(
                                                            fontSize:
                                                                size.height *
                                                                    0.018,
                                            fontFamily: 'Dbold',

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
                                width: size.width * 0.9,
                                color: Colors.white,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      left: size.width * 0.03,
                                      right: size.width * 0.03,
                                      top: size.height * 0.01,
                                      bottom: size.height * 0.02),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Order Details',
                                        style: TextStyle(
                                            fontFamily: 'DBold', fontSize: 15),
                                      ),
                                      SizedBox(
                                        height: size.height * 0.02,
                                      ),
                                      Container(
                                        child: ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          padding: EdgeInsets.all(0),
                                          itemCount: widget
                                              .newTransactins['order_contents']
                                              .length,
                                          itemBuilder: (context, contentIndex) {
                                            return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        '${widget.newTransactins['order_contents'][contentIndex]['item_count']}x (${widget.newTransactins['order_contents'][contentIndex]['item_code']}) ${widget.newTransactins['order_contents'][contentIndex]['item_name']}',
                                                        style: TextStyle(
                                                            fontSize:
                                                                size.height *
                                                                    0.022,
                                                                    fontFamily: 'Dbold',
                                                            color: textcolor),
                                                      ),
                                                      Text(
                                                        ' [${widget.newTransactins['order_contents'][contentIndex]['item_size']}]',
                                                        style: TextStyle(
                                                            fontSize:
                                                                size.height *
                                                                    0.022,
                                                                    fontFamily: 'Dbold',
                                                            color: textcolor),
                                                      ),
                                                      // Text(
                                                      //   '\$ ${widget.newTransactins['order_contents'][contentIndex]['item_price']}',
                                                      //   style: TextStyle(
                                                      //       fontSize:
                                                      //           size.height *
                                                      //               0.018,
                                                      //       color: textcolor),
                                                      // ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: size.height * 0.02,
                                                  ),
                                                  widget.newTransactins[
                                                                      'order_contents']
                                                                  [contentIndex]
                                                              [
                                                              'item_dough_type'] !=
                                                          null &&  widget.newTransactins[
                                                                      'order_contents']
                                                                  [contentIndex]
                                                              [
                                                              'item_dough_type'] !=
                                                          ''
                                                      ? Text(
                                                          '+ ${widget.newTransactins['order_contents'][contentIndex]['item_dough_type']}'
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontSize:
                                                                  size.height *
                                                                      0.018,
                                                                      letterSpacing: 0.8,
                                                              color: textcolor),
                                                        )
                                                      : SizedBox(
                                                          height: 0,
                                                          width: 0,
                                                        ),
                                                  SizedBox(
                                                    height: size.height * 0.005,
                                                  ),
                                                  widget.newTransactins[
                                                                      'order_contents']
                                                                  [contentIndex]
                                                              [
                                                              'item_dressing'] !=
                                                          null
                                                      ? Text(
                                                          '+ ${widget.newTransactins['order_contents'][contentIndex]['item_dressing']}'
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontSize:
                                                                  size.height *
                                                                      0.018,
                                                                      letterSpacing: 0.8,

                                                              color: textcolor),
                                                        )
                                                      : SizedBox(
                                                          height: 0,
                                                          width: 0,
                                                        ),
                                                  SizedBox(
                                                    height: size.height * 0.005,
                                                  ),
                                                  widget.newTransactins[
                                                                      'order_contents']
                                                                  [contentIndex]
                                                              [
                                                              'item_appetizer'] !=
                                                          null
                                                      ? Text(
                                                          '+ ${widget.newTransactins['order_contents'][contentIndex]['item_appetizer']}'
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontSize:
                                                                  size.height *
                                                                      0.018,
                                                                      letterSpacing: 0.8,

                                                              color: textcolor),
                                                        )
                                                      : SizedBox(
                                                          height: 0,
                                                          width: 0,
                                                        ),
                                                  SizedBox(
                                                    height: size.height * 0.005,
                                                  ),
                                                  widget.newTransactins[
                                                                      'order_contents']
                                                                  [contentIndex]
                                                              ['item_sauce'] !=
                                                          null
                                                      ? Text(
                                                          '+ ${widget.newTransactins['order_contents'][contentIndex]['item_sauce']}'
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontSize:
                                                                  size.height *
                                                                      0.018,
                                                                      letterSpacing: 0.8,

                                                              color: textcolor),
                                                        )
                                                      : SizedBox(
                                                          height: 0,
                                                          width: 0,
                                                        ),
                                                  SizedBox(
                                                    height: size.height * 0.005,
                                                  ),
                                                  widget.newTransactins[
                                                                      'order_contents']
                                                                  [contentIndex]
                                                              ['item_dip'] !=
                                                          null
                                                      ? Text(
                                                          '+ ${widget.newTransactins['order_contents'][contentIndex]['item_dip']}'
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontSize:
                                                                  size.height *
                                                                      0.018,
                                                                      letterSpacing: 0.8,

                                                              color: textcolor),
                                                        )
                                                      : SizedBox(
                                                          height: 0,
                                                          width: 0,
                                                        ),
                                                  Container(
                                                    // alignment: Alignment.topLeft,
                                                    width: size.width * 0.9,
                                                    color: Colors.white,
                                                    child: widget
                                                            .newTransactins[
                                                                'order_contents']
                                                                [contentIndex]
                                                                ['item_extra']
                                                            .isNotEmpty
                                                        ? ListView.builder(
                                                            physics:
                                                                NeverScrollableScrollPhysics(),
                                                            shrinkWrap: true,
                                                            itemCount: widget
                                                                .newTransactins[
                                                                    'order_contents']
                                                                    [
                                                                    contentIndex]
                                                                    [
                                                                    'item_extra']
                                                                .length,
                                                            itemBuilder:
                                                                (context,
                                                                    index) {
                                                              return Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    '+ ${widget.newTransactins['order_contents'][contentIndex]['item_extra'][index]}',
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
                                                        : Text(
                                                            "no extras"),
                                                  ),
                                                  SizedBox(height: size.height*0.01,),
                                                  Text(
                                                    '${widget.newTransactins['order_contents'][contentIndex]['item_comment']}',
                                                    style: TextStyle(
                                                        fontFamily: 'Dreglr',
                                                        color: textcolor),
                                                  ),
                                                  Container(
                                                    alignment:
                                                        Alignment.bottomRight,
                                                    child: Text(
                                                      '\€ ${widget.newTransactins['order_contents'][contentIndex]['item_price']}',
                                                      style: TextStyle(
                                                          fontFamily: 'Dbold',
                                                          fontSize: size.height*0.022,
                                                          color: textcolor),
                                                    ),
                                                  ),
                                                  Divider()
                                                ]);
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                )),
                            SizedBox(height: size.height * 0.01),
                            Container(
                              height: size.height * 0.18,
                              width: size.width,
                              color: Colors.white,
                              child: Padding(
                                padding: EdgeInsets.only(
                                    left: size.width * 0.03,
                                    right: size.width * 0.02,
                                    top: size.height * 0.01,
                                    bottom: size.height * 0.01),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'Payment summary',
                                      style: TextStyle(
                                          fontSize: size.height * 0.022,
                                          fontFamily: 'Dbold'
                                          ),
                                    ),
                                    SizedBox(
                                      height: size.height * 0.015,
                                    ),
                                     Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Delivery Charges',
                                          style: TextStyle(
                                            fontSize: size.height * 0.022,
                                            fontFamily: 'Dbold',
                                            color: textcolor,
                                          ),
                                        ),
                                        widget.newTransactins[
                                                    'order_delivery_type'] ==
                                                'L'
                                            ? Text(
                                                '\€ ${widget.newTransactins['delivery_charge']}',
                                                style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.022,
                                                    color: textcolor,
                                                    fontFamily: 'Dbold'),
                                              )
                                            : Text('\€ 0', style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.022,
                                                    color: textcolor,
                                                    fontFamily: 'Dbold'),),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Subtotal',
                                          style: TextStyle(
                                              fontSize: size.height * 0.022,
                                              color: textcolor,
                                              fontFamily: 'Dbold'),
                                        ),
                                        Text(
                                          '\€ ${widget.newTransactins['order_price']}',
                                          style: TextStyle(
                                            fontSize: size.height * 0.022,
                                            fontFamily: "Dbold",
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
                                              fontSize: size.height * 0.022,
                                              color: textcolor,
                                              fontFamily: 'DBold'),
                                        ),
                                        widget
                                                    .newTransactins[
                                                        'order_discount_2_amount']
                                                    .length >
                                                0
                                            ? Text(
                                                '\€ ${widget.newTransactins['order_discount_2_amount']}',
                                                style: TextStyle(
                                                  fontSize: size.height * 0.022,
                                                  fontFamily: "Dbold",
                                                  color: textcolor,
                                                ),
                                              )
                                            : widget.newTransactins[
                                                        'order_discount_1_amount'].length >
                                                    0
                                                ? Text(
                                                    '\€ ${widget.newTransactins['order_discount_1_amount']}',
                                                    style: TextStyle(
                                                      fontSize:
                                                          size.height * 0.022,
                                                          fontFamily: 'Dbold',
                                                      color: textcolor,
                                                    ),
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
                              height: size.height * 0.1,
                              width: size.width * 0.9,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(10),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: size.width * 0.03,
                                        right: size.width * 0.02,top: size.height*0.01),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Total',
                                          style: TextStyle(
                                            fontSize: size.height * 0.023,
                                            fontFamily: 'Dbold',
                                          ),
                                        ),
                                        Text(
                                          '\€ ${widget.newTransactins['order_final_price']}',
                                          style: TextStyle(
                                              fontSize: size.height * 0.023,
                                              fontFamily: "Dbold"),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: size.width * 0.03,
                                        right: size.width * 0.02),
                                    child: widget.newTransactins[
                                                'order_optional_payment_method'] ==
                                            'BAR'
                                        ? Container(
                                          alignment: Alignment.bottomRight,
                                          child: Text(
                                              '${widget.newTransactins['remains_to_pay']}',
                                              style: TextStyle(
                                                  fontSize:
                                                      size.height * 0.023,
                                                  fontFamily: 'Dbold',
                                                  color: Colors.black),
                                            ),
                                        )
                                        : Text(''),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: size.height * 0.03,
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: size.width * 0.04, right: size.width * 0.04),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Visibility(
                            visible: widget.time == null ? true : false,
                            child: InkWell(
                              onTap: () async {
                                // print(
                                // '${dateTime!.difference(DateTime.parse(widget.newTransactins!['order_deliery_time'])).toString().split(":")[0]}:${dateTime!.difference(DateTime.parse(widget.newTransactins!['order_deliery_time'])).toString().split(":")[1]} m'
                                // );
                                setState(() {
                                  orderTimeReduce(
                                      widget.newTransactins['order_id']);
                                  // print('Reduce Time of current id is' +
                                  //     widget.newTransactins['order_id']);
                                });
                              },
                              child: Container(
                                height: size.height * 0.05,
                                width: size.width * 0.25,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: themecolor.withOpacity(0.2)),
                                child: Center(
                                  child: Text('- 10 min',
                                      style: TextStyle(
                                          fontSize: size.height * 0.02,
                                          color: themecolor,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () async {
                              List<OrderContens>? order = [];
                              //  debugPrint(order.toString());

                              for (int i = 0;
                                  i <
                                      widget.newTransactins['order_contents']
                                          .length;
                                  i++) {
                                OrderContens extraOrderContentData = OrderContens(
                                    itemCount:
                                        '${widget.newTransactins['order_contents'][i]['item_count']}',
                                    itemName:
                                        '${widget.newTransactins['order_contents'][i]['item_name']}',
                                    itemPrice:
                                        '${widget.newTransactins['order_contents'][i]['item_price']}',
                                    itemAppetizer:
                                        widget.newTransactins['order_contents'][i]['item_appetizer']!=null? '+ ${widget.newTransactins['order_contents'][i]['item_appetizer']}':null,
                                    itemCode:
                                        '${widget.newTransactins['order_contents'][i]['item_code']}',
                                    itemComment:
                                        '${widget.newTransactins['order_contents'][i]['item_comment']}',
                                    itemDip:
                                        widget.newTransactins['order_contents'][i]['item_dip']!=null?'+ ${widget.newTransactins['order_contents'][i]['item_dip']}':null,
                                    itemDoughType:
                                      widget.newTransactins['order_contents'][i]['item_dough_type']!=null && widget.newTransactins['order_contents'][i]['item_dough_type']!='' ?  ' ${widget.newTransactins['order_contents'][i]['item_dough_type']}':null,
                                    itemDressing: 
                                       widget.newTransactins['order_contents'][i]['item_dressing']!=null? '+ ${widget.newTransactins['order_contents'][i]['item_dressing']}':null,
                                    itemSauce:
                                      widget.newTransactins['order_contents'][i]['item_sauce']!=null?  '+ ${widget.newTransactins['order_contents'][i]['item_sauce']}':null,
                                    itemSize: '${widget.newTransactins['order_contents'][i]['item_size']}',
                                    extraContent: widget.newTransactins['order_contents'][i]['item_extra']);
                                order.add(extraOrderContentData);
                              }

                              InvoiceData invoiceData = InvoiceData(
                                orderContents: order,
                                orderId: "${widget.newTransactins['order_id']}",
                                clientAddress:
                                    '${widget.newTransactins['client_address']}',
                                clientName:
                                    '${widget.newTransactins['client_name']}',
                                clientPhone:
                                    '${widget.newTransactins['client_phone']}',
                                orderTime:
                                    widget.newTransactins['formated_time'],
                                orderPrice:
                                    '${widget.newTransactins['order_price']}',
                                orderDelveryTime:
                                            widget.newTransactins['order_deliery_time'],
                                paymentMethod:
                                    '${widget.newTransactins["order_payment_method"]}',
                                optionalDiscountone:
                                    '${widget.newTransactins['order_discount_1_amount']}',
                                optionalDiscountTwo:
                                    '${widget.newTransactins['order_discount_2_amount']}',
                                remainToPay:
                                    " ${widget.newTransactins['remains_to_pay']}",
                                optinalPaymentAmount:
                                    "${widget.newTransactins['order_optional_payment_amount']}",
                                optionalPaymentMethod:
                                    "${widget.newTransactins['order_optional_payment_method']}",

                                finalPrice:
                                    '${widget.newTransactins['order_final_price']}',
                                deliveryType:
                                    "${widget.newTransactins['order_delivery_type']}",
                                deliveryCharges:
                                    "${widget.newTransactins['delivery_charge']}",

                                Asap:
                                    '${widget.newTransactins['order_asap_flag']}',
                              );

                              final pdfFile = await PdfInvoiceApi.generate(
                                invoiceData,
                              );
                              
                              // if(invoiceData.optionalDiscountone!.length>0){
                              // print('Discount one..............'+invoiceData.optionalDiscountone.toString());
                              // print('this is sameller then zero');


                              // }else{
                              // print('smaller smaller');

                              // }
                              // if(
                              //   invoiceData.optionalDiscountTwo!.length>0
                              // ){
                              // print('discount two..............'+invoiceData.optionalDiscountTwo.toString());
                              // print('this is greater then zero');


                              // }else{
                              // print('zero zero zero');

                              // }
                              // debugPrint(.toString());


                              // print(invoice.items.length);
                              // print(invoice.items[0].itemPrice);
                              // print(invoice.items[1].itemPrice);
                              await SunmiPrinter.startTransactionPrint(true);
                              await SunmiPrinter.exitTransactionPrint(true);
                              PdfApi.openFile(pdfFile);
                            },
                            child: Container(
                              height: size.height * 0.05,
                              width: size.width * 0.25,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: themecolor.withOpacity(0.2)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(printer),
                                  SizedBox(width: size.width * 0.02),
                                  Text(
                                      'Print'
                                      ,
                                      style: TextStyle(
                                          fontSize: size.height * 0.02,
                                          color: themecolor,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ),
                          Visibility(
                            visible: widget.time == null ? true : false,
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  orderTimeExtent(
                                      widget.newTransactins['order_id']);
                                  print(
                                      'Extended Time of current id is...... ${widget.newTransactins['order_id']}');
                                });
                              },
                              child: Container(
                                height: size.height * 0.05,
                                width: size.width * 0.25,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: themecolor.withOpacity(0.2)),
                                child: Center(
                                  child: Text(
                                      '+ 10 min'
                                      // '${dateTime!.difference(DateTime.parse(widget.newTransactins!['order_deliery_time'])).toString().split(":")[0]}:${dateTime!.difference(DateTime.parse(widget.newTransactins!['order_deliery_time'])).toString().split(":")[1]} m'
                                      ,
                                      style: TextStyle(
                                          fontSize: size.height * 0.02,
                                          color: themecolor,
                                          fontWeight: FontWeight.bold)),
                                )
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    // Container(
                    //   margin: EdgeInsets.only(
                    //       left: size.width * 0.04, right: size.width * 0.04),
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //       setState(() {
                    //         PdfInvoiceApi();
                    //       });
                    //       // Navigator.push(context, MaterialPageRoute(builder: (_)=>PrintNewOrderScreen()));
                    //     },
                    //     style: ButtonStyle(
                    //         shape: MaterialStateProperty.all(
                    //             RoundedRectangleBorder(
                    //                 borderRadius: BorderRadius.circular(10))),
                    //         backgroundColor:
                    //             MaterialStateProperty.all(themecolor)),
                    //     child: Center(child: Text('Confirm')),
                    //   ),
                    // )
                  ],
                ),
              )
            : Center(
                child: CircularProgressIndicator(
                  color: themecolor,
                ),
              ));
  }
}
