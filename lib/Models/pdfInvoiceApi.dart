import 'dart:developer';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:pammeal/Constants/images.dart';
import 'package:pammeal/Models/invoice_data.dart';
import 'package:pammeal/Models/pdfapi.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/widgets.dart';

class PdfInvoiceApi {
  static Future<File> generate(
    InvoiceData invoice,
    
  ) async {
    // log(invoice.orderContents.toString());

    // log(invoice.orderId.toString());

    // log(invoice.items[0].itemSize.toString());
    // log(invoice.items[1].itemSize.toString());
String? euroToPay=invoice.remainToPay;
List<dynamic> euroSign;
String result= euroToPay!.replaceAll('  €','');
euroSign=result.split(':');
// print(euroSign);
    final pdf = Document();
    final assetImage = (await rootBundle.load(pampay)).buffer.asUint8List();
    final personLocation =
        (await rootBundle.load(locationpdf)).buffer.asUint8List();
    final Customer = (await rootBundle.load(userpdf)).buffer.asUint8List();
    final userPhone = (await rootBundle.load(mobilepdf)).buffer.asUint8List();
    final pickupdelicery =
        (await rootBundle.load(pickupdf)).buffer.asUint8List();
    final delivery =
        (await rootBundle.load(deliverytruckpdf)).buffer.asUint8List();
    // final cashPamMthd = (await rootBundle.load(cashpayment+pampay)).buffer.asUint8List();
    // final cardPamMtd = (await rootBundle.load(card+pampay)).buffer.asUint8List();

    final asap = (await rootBundle.load(asappdf)).buffer.asUint8List();
    final cashPaymentMthd =
        (await rootBundle.load(cashpaypdf)).buffer.asUint8List();
    final cardPaymentMthd =
        (await rootBundle.load(visacardpdf)).buffer.asUint8List();
    final myPay = (await rootBundle.load(pampay)).buffer.asUint8List();
    pdf.addPage(pw.Page(
        pageFormat: PdfPageFormat.roll80,
        build: (pw.Context context) {
          return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  alignment: pw.Alignment.center,
                  child: pw.Image(
                    pw.MemoryImage(assetImage),
                    height: 40,
                  ),
                ),
                pw.SizedBox(height: 10),
                // pw.Column(
                //     crossAxisAlignment: pw.CrossAxisAlignment.start,
                //     children: [
                //       pw.Text('PamMeal',
                //           style: pw.TextStyle(
                //             fontSize: 25,
                //             color: PdfColor.fromInt(0xffD70F64),
                //           )),
                //       pw.Text('PamMeal Iss richtig, behalte dein Herz fur Kinder',
                //           style: pw.TextStyle(
                //             fontSize: 5,
                //             color: PdfColor.fromInt(0xffD70F64),
                //           )),
                //     ]),
                pw.Container(
                  decoration: pw.BoxDecoration(
                      border:
                          pw.Border.all(color: PdfColor.fromInt(0xff989898)),
                      borderRadius: pw.BorderRadius.circular(5)),
                  child: pw.Column(children: [
                    // SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.only(left: 5, right: 5, top: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          pw.Row(
                              mainAxisAlignment:
                                  pw.MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '#${invoice.orderId}',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: pw.FontWeight.bold),
                                ),
                                Text(
                                  '${invoice.orderTime}',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: pw.FontWeight.bold),
                                ),
                              ]),
                          Text(
                            'Delivery Time',
                            style: TextStyle(
                                fontSize: 15, fontWeight: pw.FontWeight.bold),
                          ),
                          SizedBox(height: 1),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                '${invoice.orderDelveryTime}',
                                style: TextStyle(
                                    fontWeight: pw.FontWeight.bold,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // pw.SizedBox(
                    //   height: 5,
                    // ),
                    Divider(
                        thickness: 1,
                        height: 1 * PdfPageFormat.cm,
                        color: PdfColor.fromInt(0xff989898)),
                    // pw.SizedBox(
                    //   height: 5,
                    // ),
                    Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                        right: 5,
                      ),
                      child: Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Container(
                                width: 20,
                                height: 15,
                                child: Image(pw.MemoryImage(personLocation)),
                              ),
                              SizedBox(width: 10),
                              pw.Container(
                                height: 20,
                                width: 160,
                                child: Text(
                                  '${invoice.clientAddress}',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: pw.FontWeight.bold,
                                      color: PdfColor.fromInt(0xff000000)),
                                ),
                              )
                            ],
                          ),
                          pw.SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              pw.Container(
                                width: 20,
                                height: 15,
                                child: Image(pw.MemoryImage(Customer)),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                '${invoice.clientName}',
                                style: TextStyle(
                                    color: PdfColor.fromInt(0xff000000)),
                              ),
                            ],
                          ),
                          pw.SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              pw.Container(
                                width: 15,
                                height: 15,
                                child: Image(pw.MemoryImage(userPhone)),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                '${invoice.clientPhone}',
                                style: TextStyle(
                                    color: PdfColor.fromInt(0xff000000)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Divider(
                        thickness: 1,
                        height: 1 * PdfPageFormat.cm,
                        color: PdfColor.fromInt(0xff989898)),
                    Padding(
                      padding: EdgeInsets.only(left: 5, right: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: pw.CrossAxisAlignment.center,
                        children: [
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.center,
                            children: [
                                  invoice.deliveryType == 'L'
                         ?  pw.Container(
                            height: 30,
                            child:    Image(
                                       pw.MemoryImage(delivery),
                                  height: 30),
                           ):pw.Container(
                            height: 30,
                            child:    Image(
                                       pw.MemoryImage(pickupdelicery),
                                  height: 30),
                           ),
                              SizedBox(
                                height: 10,
                              ),
                              invoice.deliveryType == 'L'
                                  ? Text(
                                      'Delivery',
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: pw.FontWeight.bold,
                                          color: PdfColor.fromInt(0xff000000)),
                                    )
                                  : Text(
                                      'Pickup',
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: pw.FontWeight.bold,
                                          color: PdfColor.fromInt(0xff000000)),
                                    ),
                            ],
                          ),
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.center,
                            children: [
                           invoice.Asap.toString() == '0'
                                  ? pw.Container(
                              height: 30,
                              child:   Image(
                                pw.MemoryImage(asap),
                              ),
                            ):Text(
                                      'ASAP',
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: pw.FontWeight.bold,
                                          color: PdfColor.fromInt(0xff000000)),
                                    ),
                              SizedBox(
                                height: 10,
                              ),
                               
                                  Text(
                                      invoice.orderTime.toString(),
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: pw.FontWeight.bold,
                                          color: PdfColor.fromInt(0xff000000)),
                                    ),
                            ],
                          ),
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.center,
                            children: [
                              invoice.paymentMethod == 'BAR'
                                  ? pw.Container(
                                    height: 30,
                                    child: Image(
                                      pw.MemoryImage(cashPaymentMthd),
                                    )
                                  )
                                  : invoice.paymentMethod == 'PAMPAY'
                                      ? pw.Container(
                                        height: 30,
                                        child: pw.Image(pw.MemoryImage(myPay),
                                          height: 20)
                                      )
                                      : invoice.paymentMethod == 'PAYPAL'
                                          ? pw.Container(
                                            child: pw.Image(
                                              pw.MemoryImage(cardPaymentMthd))
                                          )
                                          : pw.Text('Not Selected'),
                              SizedBox(
                                height: 10,
                              ),
                              invoice.paymentMethod == 'BAR'
                                  ? Text(
                                      'BAR',
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: pw.FontWeight.bold,
                                          color: PdfColor.fromInt(0xff000000)),
                                    )
                                  : invoice.paymentMethod == 'PAYPAL'
                                      ? Text(
                                          'PAYPAL',
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: pw.FontWeight.bold,
                                              color:
                                                  PdfColor.fromInt(0xff000000)),
                                        )
                                      : invoice.paymentMethod == 'PAMPAY'
                                          ? Text(
                                              'PAMPAY',
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: pw.FontWeight.bold,
                                                  color: PdfColor.fromInt(
                                                      0xff000000)),
                                            )
                                          : Text(''),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Divider(
                        thickness: 1,
                        height: 1 * PdfPageFormat.cm,
                        color: PdfColor.fromInt(0xff989898)),
                    pw.Container(
                        child: Text('Order details',
                            style: pw.TextStyle(
                                fontSize: 15, fontWeight: pw.FontWeight.bold))),
                    pw.SizedBox(height: 5),
                    pw.Padding(
                        padding: pw.EdgeInsets.only(
                          left: 5,
                          right: 5,
                        ),
                        child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              Container(
                                  // height: 500,
                                  child: pw.ListView.builder(
                                padding: pw.EdgeInsets.all(0),
                                itemCount: invoice.orderContents!.length,
                                itemBuilder: (context, contentIndex) {
                                  List<OrderContens>? extraOrderContent =
                                      invoice.orderContents;
                                  // log(extraOrderContent![contentIndex].itemAppetizer.toString());
                                  // log(b[contentIndex].extraContent.toString());
                                  return pw.Column(
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                          mainAxisAlignment: pw.MainAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              pw.MainAxisAlignment.spaceBetween,
                                          children: [
                                            pw.Container(
                                              height: 20,
                                              width: 150,
                                              child: Text(
                                                '${extraOrderContent![contentIndex].itemCount}x (${extraOrderContent[contentIndex].itemCode}) ${extraOrderContent[contentIndex].itemName}',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        pw.FontWeight.bold),
                                              ),
                                            ),
                                            Text(
                                              '[${extraOrderContent[contentIndex].itemSize}]',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight:
                                                      pw.FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        pw.SizedBox(height: 20),
                                        extraOrderContent[contentIndex]
                                                        .itemDoughType !=
                                                    '' &&
                                                extraOrderContent[contentIndex]
                                                        .itemDoughType !=
                                                    null
                                            ? Text(
                                                '+ ${extraOrderContent[contentIndex].itemDoughType}',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                ),
                                              )
                                            : pw.SizedBox(height: 0, width: 0),
                                        extraOrderContent[contentIndex]
                                                    .itemSauce !=
                                                null
                                            ? Text(
                                                '${extraOrderContent[contentIndex].itemSauce}',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                ),
                                              )
                                            : pw.SizedBox(height: 0, width: 0),
                                        extraOrderContent[contentIndex]
                                                    .itemDressing !=
                                                null
                                            ? Text(
                                                '${extraOrderContent[contentIndex].itemDressing}',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                ),
                                              )
                                            : pw.SizedBox(height: 0, width: 0),
                                        extraOrderContent[contentIndex]
                                                    .itemAppetizer !=
                                                null
                                            ? Text(
                                                '${extraOrderContent[contentIndex].itemAppetizer}',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                ),
                                              )
                                            : pw.SizedBox(height: 0, width: 0),
                                        extraOrderContent[contentIndex]
                                                    .itemDip !=
                                                null
                                            ? Text(
                                                '${extraOrderContent[contentIndex].itemDip}',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                ),
                                              )
                                            : pw.SizedBox(height: 0, width: 0),
                                        pw.Container(
                                            // width: 0,
                                            // height: 80,
                                            // alignment: pw.Alignment.topLeft,
                                            child: ListView.builder(
                                          itemCount:
                                              extraOrderContent[contentIndex]
                                                  .extraContent!
                                                  .length,
                                          itemBuilder: (context, index) {
                                            return pw.Row(
                                              children: [
                                                 pw.Column(
                                                crossAxisAlignment:
                                                    pw.CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                      '+ ${extraOrderContent[contentIndex].extraContent![index]}')
                                                ])
                                              ]
                                            );
                                          },
                                        )),
                                        pw.SizedBox(height: 10),
                                        Text(
                                          '${extraOrderContent[contentIndex].itemComment}',
                                          style: TextStyle(
                                            fontSize: 12,
                                          ),
                                        ),
                                        pw.Container(
                                          alignment: pw.Alignment.bottomRight,
                                          child: Text(
                                            String.fromCharCode(128)+'${extraOrderContent[contentIndex].itemPrice}',
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: pw.FontWeight.bold),
                                          ),
                                        ),
                                        pw.Divider(),
                                      ]);
                                },
                              ))
                            ])),
                    Divider(
                        thickness: 1,
                        height: 1 * PdfPageFormat.cm,
                        color: PdfColor.fromInt(0xff989898)),
                    Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                        right: 5,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          pw.Container(
                            alignment: pw.Alignment.center,
                            child: Text(
                              'Payment summary',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                           Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Delivery Charges',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: PdfColor.fromInt(0xff000000),
                                ),
                              ),
                              invoice.deliveryType == 'L'
                                  ? Text(
                                      String.fromCharCode(128)+'${invoice.deliveryCharges}',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: PdfColor.fromInt(0xff000000),
                                      ),
                                    )
                                  : Text(String.fromCharCode(128)+'0'),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subtotal',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: PdfColor.fromInt(0xff000000),
                                ),
                              ),
                              Text(String.fromCharCode(128)+'${invoice.orderPrice}',
                                // '\$ ${widget.newTransactins['order_contents']['item_price']}'
                                
                                style: TextStyle(
                                  fontSize: 15,
                                  color: PdfColor.fromInt(0xff000000),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          // Row(
                          //   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          //   children: [

                          //   ],
                          // ),
                         
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Discount Amount',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: PdfColor.fromInt(0xff000000),
                                ),
                              ),
                              invoice.optionalDiscountone!.length <0 
                                  ? 
                                  Text(
                                     String.fromCharCode(128)+"${invoice.optionalDiscountone}"
                                      // '\$ ${widget.newTransactins['order_contents']['item_price']}'
                                      ,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: PdfColor.fromInt(0xff000000),
                                      ),
                                    )
                                  :  invoice.optionalDiscountTwo!.length>0 
                                      ? Text(
                                          String.fromCharCode(128)+"${invoice.optionalDiscountTwo.toString()}"
                                          // '\$ ${widget.newTransactins['order_contents']['item_price']}'
                                          ,
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: PdfColor.fromInt(0xff000000),
                                          ),
                                        )
                                      : Text(String.fromCharCode(128)+'0')
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Divider(
                        thickness: 1,
                        height: 1 * PdfPageFormat.cm,
                        color: PdfColor.fromInt(0xff989898)),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 5, right: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: TextStyle(
                                fontSize: 15, fontWeight: pw.FontWeight.bold),
                          ),
                          Text(
                            String.fromCharCode(128)+'${invoice.finalPrice}',
                            // '\$ ${widget.newTransactins['order_contents']['item_price']}',
                            style: TextStyle(
                                fontSize: 15,
                                color: PdfColor.fromInt(0xff000000),
                                fontWeight: pw.FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    pw.Padding(
                        padding: pw.EdgeInsets.only(left: 5, right: 5),
                        child: pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.end,
                            children: [
                              // Text('Remains To Pay',style: pw.TextStyle(
                              //   fontSize: 18,
                              //   fontWeight: pw.FontWeight.bold

                              // )),
                              invoice.optionalPaymentMethod == 'BAR'
                                  ? Text(
                                      euroSign[0]+':'+String.fromCharCode(128)+euroSign[1],
                                      
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: pw.FontWeight.bold,
                                        color: PdfColor.fromInt(0xff000000),
                                      ),
                                    )
                                  : invoice.optionalPaymentMethod == 'PAMPAY'
                                      ? Text(  euroSign[0]?String.fromCharCode(128):'' ,
                                          style: TextStyle(
                                              fontSize: 15,
                                              color:
                                                  PdfColor.fromInt(0xff000000),
                                              fontWeight: pw.FontWeight.bold))
                                      : Text(''),
                            ]))
                  ]),
                ),
                pw.SizedBox(height: 10),
                pw.Container(
                    alignment: pw.Alignment.center,
                    // width: 200,
                    child: Text('Thanks for using PamMeal',
                        style: pw.TextStyle(
                          fontSize: 12,
                        )))
              ]);
        }));

    return PdfApi.saveDocument(name: 'PamMeal.pdf', pdf: pdf);
  }

  // static Widget buildHeader(Invoice invoice) => Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         SizedBox(height: 0.05 * PdfPageFormat.cm),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             buildSupplierAddress(invoice.supplier),
  //           ],
  //         ),
  //         SizedBox(height: 1 * PdfPageFormat.cm),
  //         Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             pw.Row(mainAxisAlignment: pw.MainAxisAlignment.start, children: [
  //               buildInvoiceInfo(invoice.info),
  //             ]),
  //             pw.SizedBox(height: 20),
  //             buildCustomerAddress(invoice.customer),
  //           ],
  //         ),
  //       ],
  //     );

  // static Widget buildCustomerAddress(Customer customer) => Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text('Customer Name:   ${customer.clientName!}',
  //             style: TextStyle(fontWeight: FontWeight.bold)),
  //         Text('Address:    ${customer.clientAddress!}'),
  //         Text('Phone:   ${customer.clientPhone!}'),
  //         pw.SizedBox(height: 20),
  //         Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
  //           pw.Text('Bestellung Lieferung &'),
  //           SizedBox(width: 20),
  //           pw.Text(customer.orderPaymentMethod!),
  //         ]),
  //         pw.SizedBox(height: 20),
  //         pw.Column(
  //             mainAxisAlignment: pw.MainAxisAlignment.center,
  //             crossAxisAlignment: pw.CrossAxisAlignment.center,
  //             children: [
  //               pw.Center(
  //                 child: pw.Text('** Lieferung zu sofot **'),
  //               ),
  //               pw.Center(child: pw.Text(customer.orderDelieryTime!))
  //             ]),
  //       ],
  //     );

  // static Widget buildInvoiceInfo(InvoiceInfo info) {
  //   final titles = <String>[
  //     'Invoice Date:',
  //     // info.orderDelieryTime!,
  //     'Invoice Number:',
  //     // info.orderId!
  //   ];

  //   return pw.Column(children: [
  //     pw.Row(children: [
  //       pw.Row(
  //         mainAxisAlignment: MainAxisAlignment.end,
  //         children: List.generate(titles.length, (index) {
  //           final title = titles[index];

  //           return buildText(title: title, value: '', width: 130);
  //         }),
  //       )
  //     ])
  //   ]);
  // }

  // static Widget buildSupplierAddress(Supplier supplier) => Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // Text(supplier.name, style: TextStyle(fontWeight: FontWeight.bold)),
  //         // SizedBox(height: 1 * PdfPageFormat.mm),
  //         Text(supplier.address),
  //         SizedBox(height: 1 * PdfPageFormat.mm),
  //         Text(supplier.phone, style: TextStyle(fontWeight: FontWeight.bold)),
  //       ],
  //     );

  // static Widget buildTitle(Invoice invoice) => Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // Text(
  //         //   'INVOICE',
  //         //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
  //         // ),
  //         // SizedBox(height: 0.4 * PdfPageFormat.cm),
  //         // Text(invoice.info.orderDelieryTime!),
  //         // SizedBox(height: 0.8 * PdfPageFormat.cm),
  //       ],
  //     );

  // static Widget buildInvoice(Invoice invoice) {
  //   // final headers = [
  //   //   'Description',
  //   //   'Date',
  //   //   'Quantity',
  //   //   'Unit Price',
  //   //   'VAT',
  //   //   'Total'
  //   // ];
  //   // final data = invoice.items.map((item) {
  //   //   final total = item.itemPrice !* int.parse(item.itemCount!) * (1 + 0);

  //   //   return [
  //   //     item.itemCount,item.itemName,item.itemSize

  //   //   ];
  //   // }).toList();

  //   return Container(
  //     margin: pw.EdgeInsets.only(left: 20, right: 100),
  //     color: PdfColors.white,
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
  //           Text(
  //             '${invoice.items[0].itemCount}x',
  //           ),
  //           pw.SizedBox(width: 20),
  //           Text(
  //             invoice.items[0].itemName.toString(),
  //           ),
  //           pw.Spacer(),
  //           pw.Row(children: [
  //             Text(
  //               '[${invoice.items[0].itemSize}]',
  //             )
  //           ]),
  //         ]),
  //       ],
  //     ),
  //   );
  //   // return Table.fromTextArray(
  //   //   data: data,
  //   //   border: null,
  //   //   cellAlignments: {
  //   //     0: Alignment.center,
  //   //     1: Alignment.center,
  //   //     2: Alignment.center,
  //   //     3: Alignment.center,
  //   //     4: Alignment.center,
  //   //     5: Alignment.center,
  //   //   },
  //   // );
  // }

  // static Widget buildTotal(Invoice invoice) {
  //   int netTotal = 0;
  //   //  = invoice.items
  //   //     .map((item) => item.itemPrice !* int.parse(item.itemCount!))
  //   //     .reduce((item1, item2) => item1 + item2);

  //   for (var item in invoice.items) {
  //     // netTotal+=int.parse(item.itemPrice!) * int.parse(item.itemCount!);
  //     //  log((int.parse(item.itemPrice!) * int.parse(item.itemCount!)).toString());

  //   }
  //   // log(netTotal.toString());
  //   final vatPercent = 30;
  //   // invoice.items.first.itemPrice;
  //   final vat = netTotal * (vatPercent);
  //   final total = netTotal + vat;

  //   return Container(
  //     alignment: Alignment.centerRight,
  //     child: Row(
  //       children: [
  //         Spacer(flex: 6),
  //         Expanded(
  //           flex: 4,
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               buildText(
  //                 title: 'Net total',
  //                 value: Utils.formatPrice((netTotal.toString())),
  //                 unite: true,
  //               ),
  //               buildText(
  //                 title: 'Delivery: ${vatPercent * 0}',
  //                 value: Utils.formatPrice('0'),
  //                 unite: true,
  //               ),
  //               Divider(),
  //               buildText(
  //                 title: 'Total',
  //                 titleStyle: TextStyle(
  //                   fontSize: 14,
  //                   fontWeight: FontWeight.bold,
  //                 ),
  //                 value: Utils.formatPrice(netTotal.toString()),
  //                 unite: true,
  //               ),
  //               SizedBox(height: 2 * PdfPageFormat.mm),
  //               Container(height: 1, color: PdfColors.grey400),
  //               SizedBox(height: 0.5 * PdfPageFormat.mm),
  //               Container(height: 1, color: PdfColors.grey400),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // static Widget buildFooter(Invoice invoice) => Column(
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         Divider(),
  //         SizedBox(height: 2 * PdfPageFormat.mm),
  //         buildSimpleText(title: 'Address', value: invoice.supplier.address),
  //         SizedBox(height: 1 * PdfPageFormat.mm),
  //         buildSimpleText(title: 'Paypal', value: invoice.supplier.paymentInfo),
  //       ],
  //     );

  // static buildSimpleText({
  //   required String title,
  //   required String value,
  // }) {
  //   final style = TextStyle(fontWeight: FontWeight.bold);

  //   return Row(
  //     mainAxisSize: MainAxisSize.min,
  //     crossAxisAlignment: pw.CrossAxisAlignment.end,
  //     children: [
  //       Text(title, style: style),
  //       SizedBox(width: 2 * PdfPageFormat.mm),
  //       Text(value),
  //     ],
  //   );
  // }

  // static buildText({
  //   required String title,
  //   required String value,
  //   double width = double.infinity,
  //   TextStyle? titleStyle,
  //   bool unite = false,
  // }) {
  //   final style = titleStyle ?? TextStyle(fontWeight: FontWeight.bold);

  //   return Container(
  //     width: width,
  //     child: Row(
  //       children: [
  //         Expanded(child: Text(title, style: style)),
  //         Text(value, style: unite ? style : null),
  //       ],
  //     ),
  //   );
  // }
}
