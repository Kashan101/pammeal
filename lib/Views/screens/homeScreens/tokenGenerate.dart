import 'package:flutter/material.dart';
import 'package:pammeal/Constants/colors.dart';
import 'package:pammeal/Constants/images.dart';
import 'package:pammeal/Views/screens/homeScreens/allOrderPage.dart';
import 'package:pammeal/Views/screens/homeScreens/homePage.dart';
import 'package:pammeal/Views/screens/homeScreens/sharedPrefrences.dart';
import 'package:pammeal/Constants/globals.dart' as globals;

class TokenGenerate extends StatefulWidget {
  TokenGenerate({Key? key}) : super(key: key);

  @override
  State<TokenGenerate> createState() => _TokenGenerateState();
}

TextEditingController controller = TextEditingController();
// Obtain shared preferences.

final formKey = GlobalKey<FormState>();

class _TokenGenerateState extends State<TokenGenerate> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Padding(
            padding: EdgeInsets.only(
              top: size.height * 0.08,
            ),
            child: Column(children: [
              Image.asset(
                logopdf,
                height: size.height * 0.08,
              ),
              SizedBox(
                height: size.height * 0.05,
              ),
              Column(
                children: [
                  Text(
                    'To Proceed Next Please',
                    style: TextStyle(
                      fontSize: size.height * 0.02,
                      color: textcolor,
                      // fontWeight: FontWeight.bold
                    ),
                  ),
                  Text(
                    'Enter Your Resturant Token!',
                    style: TextStyle(
                      fontSize: size.height * 0.02,
                      color: textcolor,
                      // fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: size.height * 0.2,
              ),
              Center(
                child: Container(
                  height: size.height * 0.08,
                  width: size.width * 0.8,
                  child: TextFormField(
                    maxLength: 10,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please Enter the code';
                      } else if (value.length < 10 || value.length > 10) {
                        return 'Length should not be less or more then Ten';
                      }
                    },
                    controller: controller,
                    decoration: InputDecoration(
                      counterStyle: TextStyle(
                          color: Colors.white, fontSize: size.height * 0.018),
                      fillColor: Colors.white,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: textcolor)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: textcolor),
                      ),
                      hintText: "Enter The Resturant Code",
                      contentPadding: EdgeInsets.only(
                          left: 22, top: 2, right: 0, bottom: 0),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: size.height * 0.04,
              ),
              Container(
                height: size.height * 0.05,
                width: size.width * 0.8,
                child: ElevatedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await Sharedpref().setToken(controller.text.trim());
                        setState(() {
                          globals.reqToken = controller.text.trim();
                        });
                        controller.clear();
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (_) => AllOrderPageScreen()),
                            (route) => false);

                        // //  Sharedpref().setToken('Token', Sharedpref().token);
                        //   Navigator.push(context, MaterialPageRoute(builder: (_)=>HompageScreen()));
                      }
                    },
                    style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(themecolor),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        )),
                    child: Center(child: Text('Next'))),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
