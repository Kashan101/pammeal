import 'package:flutter/material.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Views/widgets/Saleswidget.dart';

import '../../../appprovider/appProvider.dart';

class WeeklyReportScreen extends StatefulWidget {
  WeeklyReportScreen({Key? key}) : super(key: key);

  @override
  State<WeeklyReportScreen> createState() => _WeeklyReportScreenState();
}

class _WeeklyReportScreenState extends State<WeeklyReportScreen> {
 
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getWeeklySales();
  }
  var weeklySales;
getWeeklySales()async{
  weeklySales = await ApiRepo().fetchWeeklySales();
  debugPrint('Your sales are'+weeklySales.toString());
  setState(() {
    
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
          'Weekly Report',
          style: TextStyle(
              fontSize: size.height * 0.02,
              color: Colors.white,
              fontFamily: "Dbold"),
        ),
        centerTitle: true,
      ),
      body: weeklySales!=null? Container(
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
                 SalesWidget(euroSign: '',color: themecolor, price: weeklySales['total_orders'].toString(), text: 'Total Orders'),
                 SalesWidget(euroSign: '\€',color: compltordrclr, price: weeklySales['total_money'].toString(), text: 'Total Money'),

               ],
             ),
             SizedBox(
              height: size.height*0.03,
             ),
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 SalesWidget(euroSign: '\€',color: totlonlineclr, price: weeklySales['total_paypal_money'].toString(), text: 'Total Paypal'),
                 SalesWidget(euroSign: '\€',color: newordrclr, price: weeklySales['total_cash_money'].toString(), text: 'Total Cash'),

               ],
             ),
              SizedBox(
              height: size.height*0.03,
             ),
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 SalesWidget(euroSign: '\€',color: pendnordrclr, price: weeklySales['total_pampay_money'].toString(), text: 'Total Pampay'),

               ],
             ),

            ],
          ),
        ),
      ):Center(
        child: CircularProgressIndicator(
          color: themecolor,
        ),
      ),
    );
  }
}
