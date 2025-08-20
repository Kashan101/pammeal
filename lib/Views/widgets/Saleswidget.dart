// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class SalesWidget extends StatefulWidget {
  SalesWidget(
      {Key? key, required this.color, required this.price, required this.text, required this.euroSign })
      : super(key: key);

  Color? color;
  String? text;
  String? price;
  String? euroSign;

  @override
  State<SalesWidget> createState() => _SalesWidgetState();
}

class _SalesWidgetState extends State<SalesWidget> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
      child: Row(
        children: [
          Container(
            height: size.height * 0.13,
            width: size.width * 0.45,
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                  left: size.width * 0.03, top: size.height * 0.015),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.text.toString(),
                    style: TextStyle(
                        fontSize: size.height * 0.023,
                        color: Colors.white,
                        fontFamily: "Dbold"),
                  ),
                  SizedBox(
                    height: size.height * 0.03,
                  ),
                  Text(
                    '${widget.euroSign} ${widget.price.toString()}',
                    style: TextStyle(
                        fontSize: size.height * 0.023,
                        color: Colors.white,
                        fontFamily: "Dbold"),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
