class InvoiceData {
  String? orderId;
  String? orderDelveryTime;
  String? orderTime;
  String? Asap;
  String? clientName;
  String? clientAddress;
  String? clientPhone;
  String? paymentMethod;
  String? orderPrice;
 String?  finalPrice;
  String? orderDeleryType;
  String? optionalDiscountone;
  String? optionalDiscountTwo;
  String? remainToPay;
  String? deliveryType;
  String? deliveryCharges;
  String? optionalPaymentMethod;
  String? optinalPaymentAmount;
 final List<OrderContens>? orderContents;
  InvoiceData(
      {this.orderId,
      this.Asap,
      this.clientAddress,
      this.clientName,
      this.clientPhone,
      this.orderDelveryTime,
      this.orderPrice,
      this.orderTime,
      this.paymentMethod,
      this.finalPrice,  
      this.orderDeleryType,
      this.optionalDiscountone,
      this.optionalDiscountTwo,
      this.orderContents,
      this.remainToPay,
      this.deliveryType,
      this.deliveryCharges,
      this.optionalPaymentMethod,
      this.optinalPaymentAmount
      });
    
}

  class OrderContens {
  final String? itemCode;
  final String? itemName;
  final String? itemCount;
  final String? itemSize;
  final String? itemDoughType;
  final String? itemComment;
  final String? itemPrice;
  final String? itemDressing;
  final String? itemAppetizer;
  final String? itemSauce;
  final String? itemDip;



  final List<dynamic>? extraContent;


  const OrderContens({
    this.itemCode,
    this.itemName,
    this.itemCount,
    this.itemSize,
    this.itemDoughType,
    this.itemComment,
    this.itemPrice,
     this.extraContent,
     this.itemAppetizer,
     this.itemDip,
     this.itemDressing,
     this.itemSauce

    
  });
        
      }

      