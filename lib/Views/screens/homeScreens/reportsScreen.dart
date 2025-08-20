import 'package:flutter/material.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Constants/images.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({Key? key}) : super(key: key);

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  bool isThemeclr=false;
  int isIndex=0;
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
            child: Icon(Icons.arrow_back_ios,color: Colors.white,size:size.height*0.025,)),
        title: Text('Reports',style: TextStyle(
          fontSize: size.height*0.02,
          color: Colors.white
        ),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.only(left: size.width*0.04,right: size.width*0.04),
          child: Column(
            children: [
              SizedBox(height: size.height*0.02,),
              Container(
                height: size.height*0.06,

                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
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
                              width: size.width*0.28,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: isIndex==index?themecolor: themecolor.withOpacity(0.2)
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Text('Online payed ',style: TextStyle(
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
              SizedBox(height: size.height*0.03,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Order list',style: TextStyle(
                    fontSize: size.height*0.018,
                  ),),
                  Image.asset(sorticon)
                ],
              ),
              SizedBox(height: size.height*0.02,),
              Container(
                height: size.height*0.4,
                child: ScrollConfiguration(
                  behavior: ScrollBehavior(),
                  child: GlowingOverscrollIndicator(
                    color: themecolor,
                    axisDirection: AxisDirection.down,
                    child: ListView.builder(
                        itemCount: 2,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context,index){
                          return  Container(
                            margin: EdgeInsets.only(top: size.height*0.02),
                            child: Stack(
                              children: [
                                Container(
                                    height: size.height*0.055,
                                    width: size.width,
                                    decoration: BoxDecoration(
                                      color: themecolor,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                        topRight: Radius.circular(10),
                                      ),
                                    ),
                                    child:Padding(
                                      padding:  EdgeInsets.only(left: size.width*0.02,right: size.width*0.02,bottom: size.height*0.01),
                                      child: Row(
                                        children: [
                                          Image.asset(neworder),
                                          SizedBox(width: size.width*0.02,),
                                          Text('Received, 1 min ago',style: TextStyle(
                                              color: Colors.white
                                          ),),
                                          Spacer(),
                                          Row(
                                            children: [
                                              Image.asset(timer),
                                              SizedBox(width: size.width*0.02,),
                                              Text('00:16',style: TextStyle(
                                                  color: Colors.white
                                              ),)
                                            ],
                                          )
                                        ],
                                      ),
                                    )),

                                Container(
                                  margin: EdgeInsets.only(top: size.height*0.04),
                                  height: size.height*0.135,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10)
                                  ) ,
                                  child: Padding(
                                    padding:  EdgeInsets.only(top: size.height*0.03,left: size.width*0.03,right: size.width*0.03),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(location),
                                            SizedBox(width: size.width*0.02,),
                                            Text('234, Street 67, Berlin',style: TextStyle(

                                            ),)
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(user),
                                            SizedBox(width: size.width*0.02,),
                                            Text('to Mr. Jamed Hunt',style: TextStyle(
                                                color: textcolor,
                                                fontSize: size.height*0.015
                                            ),),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text("2x  cheese Burger, 2x Fries, 1x 7up",style: TextStyle(
                                                color: textcolor,
                                                fontSize: size.height*0.015
                                            ),),
                                            Spacer(),
                                            Row(
                                              children: [
                                                Text('Payed by visa',style: TextStyle(
                                                    color: textcolor,
                                                    fontSize: size.height*0.015
                                                ),),
                                                SizedBox(width: size.width*0.03,),
                                                Image.asset(card)
                                              ],
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Padding(
                                              padding:  EdgeInsets.only(left: size.width*0.032),
                                              child: Row(
                                                children: [
                                                  Icon(Icons.add,color: textcolor,size: size.height*0.022,),
                                                  Text('Mayo (\$0.5), Fries(\$3)',style: TextStyle(
                                                      color: textcolor,
                                                      fontSize: size.height*0.015
                                                  ),)
                                                ],
                                              ),
                                            ),
                                            Spacer(),
                                            Row(
                                              children: [
                                                Text('Total',style: TextStyle(
                                                    color: textcolor
                                                ),),
                                                SizedBox(width: size.width*0.02,),
                                                Text('\$ 23',style: TextStyle(
                                                    color: themecolor
                                                ),),
                                              ],
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        }),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
