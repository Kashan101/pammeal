
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pammeal/Views/screens/homeScreens/printNewOrderScreen.dart';

import '../../../Constants/colors.dart';
import '../../../Constants/images.dart';

class NewOrderDetailScreen extends StatefulWidget {
   NewOrderDetailScreen({Key? key,required this.newTransactins}) : super(key: key);
 final dynamic newTransactins;
  @override
  State<NewOrderDetailScreen> createState() => _NewOrderDetailScreenState();
}
DateTime? dateTime;
DateFormat? dateFormat=DateFormat('yyy-MM-dd'); 
class _NewOrderDetailScreenState extends State<NewOrderDetailScreen> {

  bool isThemeclr=false;
  int isIndex=0;
  @override
  void initState() {
    dateTime =DateTime.now();
    super.initState();
    // print(widget.newTransactins);
// print(widget.newTransactins['order_contents']["item_extra"]);

  }
  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: bckgrnclr,
      appBar: AppBar(
        backgroundColor: themecolor,
        leading: InkWell(
            onTap: (){
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('New Order',style: TextStyle(
                fontSize: size.height*0.02
            ),),
          ],
        ),
        actions: [
          Image.asset(notfiction)
        ],
      ),
      body: 
      widget.newTransactins!=null?   
       SingleChildScrollView(
         child: Column(
           children: [
             Container(
              height: size.height*0.7,
               child: Padding(
                 padding:  EdgeInsets.only(left: size.width*0.04,right: size.width*0.04,top: size.height*0.025),
                 child: ListView(
                  padding: EdgeInsets.all(0),
                   children: [
                    
                    widget.newTransactins!.length>0?
                     Container(
                       height: size.height*0.05,
                       width: size.width*0.9,
                       decoration: BoxDecoration(
                         color: Colors.white,
                         borderRadius: BorderRadius.only(
                           topLeft: Radius.circular(10),
                           topRight: Radius.circular(10),
                         ),
                       ),
                       child: Padding(
                         padding:  EdgeInsets.only(left: size.width*0.03,right: size.width*0.02),
                         child: Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Text(
                            ' ${widget.newTransactins['order_id']}',
                             style: TextStyle(
                               fontSize: size.height*0.015,
                             ),),
                           Text(     '${DateFormat('EEEE').format(DateTime.parse(widget.newTransactins['order_deliery_time']))}, ${DateFormat.jm().format(DateTime.parse(widget.newTransactins['order_deliery_time']))}, ${DateTime.parse(widget.newTransactins['order_deliery_time']).year}',
                           style: TextStyle(
                               fontSize: size.height*0.015,
                               color: textcolor
                             ),),
                           ],
                         ),
                       ),
                     )
                     :Center(
                       child: Text('No Data Found'),
                     ),
                     SizedBox(height: size.height*0.01,),
                     Container(
                       height: size.height*0.11,
                       width: size.width*0.9,
                         color: Colors.white,
                       child: Padding(
                         padding:  EdgeInsets.only(left: size.width*0.03,right: size.width*0.02,top: size.height*0.01,bottom: size.height*0.01),
                         child: Column(
                           mainAxisAlignment: MainAxisAlignment.spaceAround,
                           children: [
                             Row(
                               children: [
                                Image.asset(location),
                                 SizedBox(width: size.width*0.02,),
                                 Text(
                                ' ${widget.newTransactins['client_address']}',
                                 style: TextStyle(
                                   fontSize: size.height*0.018,
                                 ),),
                               ],
                             ),
                             Row(
                               children: [
                                Image.asset(user),
                                 SizedBox(width: size.width*0.02,),
                                 Text(
                                   '${widget.newTransactins['client_name']}',
                                 style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor
                                 ),),
                               ],
                             ),
                             Row(
                               children: [
                                Image.asset(phone),
                                 SizedBox(width: size.width*0.02,),
                                 Text(
                                   '${widget.newTransactins['client_phone']}',
                                 style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor
                                 ),),
                               ],
                             ),
                           ],
                         ),
                       ),
                     ),
                     SizedBox(height: size.height*0.01,),
                     Container(
                       height: size.height*0.05,
                       width: size.width*0.9,
                       color: Colors.white,
                       child: Padding(
                         padding:  EdgeInsets.only(left: size.width*0.03,right: size.width*0.02),
                         child: Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Row(
                               children: [
                                 Image.asset(truck),
                                 SizedBox(
                                   width: size.width*0.025,
                                 ),
                                 Text('Delivery',style: TextStyle(
                                   fontSize: size.height*0.015,
                                   color: textcolor
                                 ),),
                               ],
                             ),
                             Row(
                               children: [
                                 Image.asset(timer,color: textcolor,),
                                 SizedBox(
                                   width: size.width*0.025,
                                 ),
                                 Text('Asap',style: TextStyle(
                                     fontSize: size.height*0.015,
                                     color: textcolor
                                 ),),
                               ],
                             ),
                             Row(
                               children: [
                                 Image.asset(card),
                                 SizedBox(
                                   width: size.width*0.025,
                                 ),
                                 Text('Visa',style: TextStyle(
                                     fontSize: size.height*0.015,
                                     color: textcolor
                                 ),),
                               ],
                             ),
                           ],
                         ),
                       ),
                     ),
                     SizedBox(height: size.height*0.01,),
                     Container(
                       height: size.height*0.2,
                       width: size.width*0.9,
                       color: Colors.white,
                       child: Padding(
                         padding:  EdgeInsets.only(left: size.width*0.03,right: size.width*0.02,top: size.height*0.02,),
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text('Order details',
                             style: TextStyle(
                               fontSize: size.height*0.018
                             ),),
                             SizedBox(height: size.height*0.015,),
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text(
                                   '1x(100) Margerita'
                                   '${widget.newTransactins['order_contents']['item_count']}x ${widget.newTransactins['order_contents']['item_name']}'
                                 ,style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor
                                 ),),
                                 Text(
                                   '\$ ${widget.newTransactins['order_contents']['item_price']}'
                                 ,style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor
                                 ),),
                               ],
                             ),
                             Padding(
                               padding: EdgeInsets.only(left: size.width*0.045),
                               child: Text(
                                 ' ${widget.newTransactins['order_contents']['item_extra']}'
                               ,
                               style: TextStyle(
                                 fontSize: size.height*0.012,
                                 color: textcolor
                               ),),
                             ),
                             Divider(
                               thickness: 1,
       
                             ),
                             ],
                         ),
                       ),
                     ),
                     SizedBox(height:size.height*0.01),
                     Container(
                       height: size.height*0.15,
                       width: size.width,
                       color: Colors.white,
                       child: Padding(
                         padding:  EdgeInsets.only(left: size.width*0.03,right: size.width*0.02,top: size.height*0.01,bottom: size.height*0.01),
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           mainAxisAlignment: MainAxisAlignment.spaceAround,
                           children: [
                             Text('Payment summary',style: TextStyle(
                               fontSize: size.height*0.018
                             ),),
                             SizedBox(height: size.height*0.015,),
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text('Subtotal',style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor,
                                 ),),
                                 Text(
                                   '\$ ${widget.newTransactins['order_contents']['item_price']}'
                                 ,style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor,
                                 ),),
                               ],
                             ),
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text('Tax',style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor,
                                 ),),
                                 Text('\$ 0.00',style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor,
                                 ),),
                               ],
                             ),
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text('Delivery Charges',style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor,
                                 ),),
                                 Text('\$ 0.00',style: TextStyle(
                                   fontSize: size.height*0.018,
                                   color: textcolor,
                                 ),),
                               ],
                             ),
                           ],
                         ),
                       ),
                     ),
                     SizedBox(height: size.height*0.01,),
                     Container(
                       height: size.height*0.05,
                       width: size.width*0.9,
                       decoration: BoxDecoration(
                         color: Colors.white,
                         borderRadius: BorderRadius.only(
                           bottomLeft: Radius.circular(10),
                           bottomRight: Radius.circular(10),
                         ),
                       ),
                       child: Padding(
                         padding:  EdgeInsets.only(left: size.width*0.03,right: size.width*0.02),
                         child: Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Text('Total',style: TextStyle(
                               fontSize: size.height*0.018,
                             ),),
                             Text(
                               '\$ ${widget.newTransactins['order_contents']['item_price']}',
                             style: TextStyle(
                                 fontSize: size.height*0.018,
                                 color: textcolor
                             ),),
                           ],
                         ),
                       ),
                     ),
                   ],
                 ),
               ),
             ),
              SizedBox(
                           height: size.height*0.03,
                         ),
                         Container(
                           height: size.height*0.06,
                           margin: EdgeInsets.only(left: size.width*0.03,right: size.width*0.03),
                           child: ListView.builder(
                            padding: EdgeInsets.all(0),
                             scrollDirection: Axis.horizontal,
                               itemCount: 
                               widget.newTransactins['order_deliery_time'].length,
                               itemBuilder: (context, index){
                             return  Row(
                               children: [
                                 SizedBox(width: size.width*0.02,),
                                 InkWell(
                                   onTap: (){
                                     setState(() {
                                       isThemeclr=!isThemeclr;
                                       isIndex=index;
                                     });
                                   },
                                   child: Container(
                                     height: size.height*0.05,
                                     width: size.width*0.2,
                                     decoration: BoxDecoration(
                                         borderRadius: BorderRadius.circular(10),
                                         color: isIndex==index?themecolor: themecolor.withOpacity(0.2)
                                     ),
                                     child: Stack(
                                       children: [
                                         Center(
                                           child: Text( 
                                             '${dateTime!.difference(DateTime.parse(widget.newTransactins!['order_deliery_time'])).toString().split(":")[0]}:${dateTime!.difference(DateTime.parse(widget.newTransactins!['order_deliery_time'])).toString().split(":")[1]} m'
                                           ,style: TextStyle(
                                               fontSize: size.height*0.02,
                                               color:isIndex==index?Colors.white: themecolor,)
                                           ),
                                         ),
                                         Container(
                                             margin: EdgeInsets.only(right: 5),
                                             alignment: Alignment.topRight,
                                             child: Icon(Icons.check,color:isIndex==index?Colors.white: themecolor.withOpacity(0.0),size: size.height*0.02,)),
                                       ],
                                     ),
                                   ),
                                 ),
                               ],
                             );
                           }),
                         ),
              SizedBox(height: size.height*0.02,),
                         Container(
                          margin: EdgeInsets.only(left: size.width*0.04,right: size.width*0.04),
                           child: ElevatedButton(
                             onPressed: (){
                              //  Navigator.push(context, MaterialPageRoute(builder: (_)=>PrintOrderScreen()));
                             },
                             style: ButtonStyle(
                               shape: MaterialStateProperty.all(RoundedRectangleBorder(
                                 borderRadius: BorderRadius.circular(10)
                               )),
                               backgroundColor: MaterialStateProperty.all(themecolor)
                             ),
                             child:Center(child: Text('Confirm')) ,
                           ),
                         )
           ],
         ),
       )
      :Center(
        child: CircularProgressIndicator(
          color: themecolor,
        ),
      )
    );
  }
}
