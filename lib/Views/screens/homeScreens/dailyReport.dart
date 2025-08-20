import 'package:flutter/material.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Views/screens/homeScreens/Notifications.dart';
import 'package:pammeal/Views/widgets/Saleswidget.dart';
import 'package:pammeal/appprovider/appProvider.dart';

class DailyReportScreen extends StatefulWidget {
  DailyReportScreen({Key? key}) : super(key: key);

  @override
  State<DailyReportScreen> createState() => _DailyReportScreenState();
}

class _DailyReportScreenState extends State<DailyReportScreen> {
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDailyReports();
  }
  var dailySales;
  getDailyReports()async{
    dailySales = await ApiRepo().fetchDailySales();
    setState(() {
      debugPrint('your Daily sales are'+ dailySales.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: themecolor,
        leading: InkWell(
          onTap: (){
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: size.height * 0.02,
          ),
        ),
        title: Text(
          'Daily Report',
          style: TextStyle(
              fontSize: size.height * 0.02,
              color: Colors.white,
              fontFamily: "Dbold"),
        ),
        centerTitle: true,
      ),
      body: 
      dailySales!=null? 
      Container(
        height: size.height * 1.0,
        width: size.width,
        child: Padding(
          padding:
              EdgeInsets.only(left: size.width * 0.03, top: size.height * 0.02,right: size.width*0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'All Orders',
                style: TextStyle(
                    fontSize: size.height * 0.02, fontFamily: "Mdemi"),
              ),
              SizedBox(
                height: size.height * 0.03,
              ),
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 SalesWidget(euroSign: '', color: themecolor, price: dailySales['total_orders'].toString(), text: 'Total Orders'),
                 SalesWidget(euroSign: '\€',color: compltordrclr, price: dailySales['total_money'].toString(), text: 'Total Money'),

               ],
             ),
             SizedBox(
              height: size.height*0.03,
             ),
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 SalesWidget(euroSign: '\€',color: totlonlineclr, price: dailySales['total_paypal_money'].toString(), text: 'Total PayPal'),
                 SalesWidget(euroSign: '\€',color: newordrclr, price: dailySales['total_cash_money'].toString(), text: 'Total Cash'),

               ],
             ),
              SizedBox(
              height: size.height*0.03,
             ),
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 SalesWidget(euroSign: '\€',color: pendnordrclr, price: dailySales['total_pampay_money'].toString(), text: 'Total PamPay'),

               ],
             ),
           
            ],
          ),
        ),
      )
      :Center(
        child: CircularProgressIndicator(
          color: themecolor,
        ),
      )
      ,
    );
  }
}
