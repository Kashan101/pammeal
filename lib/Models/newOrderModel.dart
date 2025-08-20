class NewOrderModel {
  final String? orderId;
  final String? status;
  final String? clientFullname;
  final String? clientPhone;
  final String? clientAddress;
  final String? floor;
  final String? clientComment;
  final String? orderPrice;
  final String? totalItems;
  final String? deliveryTime;
  final String? orderTime;
  final String? paymentMethod;
  final String? payWithAmt;
  final String? deliveryType;
  final String? asapFlag;
  final String? discount1Amount;
  final String? discount2Amount;
  final String? optionalPaymentMethod;
  final String? optionalPaymentAmount;
  final TranContents? tranContents;

  NewOrderModel({
    this.orderId,
    this.status,
    this.clientFullname,
    this.clientPhone,
    this.clientAddress,
    this.floor,
    this.clientComment,
    this.orderPrice,
    this.totalItems,
    this.deliveryTime,
    this.orderTime,
    this.paymentMethod,
    this.payWithAmt,
    this.deliveryType,
    this.asapFlag,
    this.discount1Amount,
    this.discount2Amount,
    this.optionalPaymentMethod,
    this.optionalPaymentAmount,
    this.tranContents,
  });

  NewOrderModel.fromJson(Map<String, dynamic> json)
      : orderId = json['order_id'] as String?,
        status = json['status'] as String?,
        clientFullname = json['clientFullname'] as String?,
        clientPhone = json['clientPhone'] as String?,
        clientAddress = json['clientAddress'] as String?,
        floor = json['floor'] as String?,
        clientComment = json['clientComment'] as String?,
        orderPrice = json['orderPrice'] as String?,
        totalItems = json['totalItems'] as String?,
        deliveryTime = json['deliveryTime'] as String?,
        orderTime = json['orderTime'] as String?,
        paymentMethod = json['paymentMethod'] as String?,
        payWithAmt = json['payWithAmt'] as String?,
        deliveryType = json['deliveryType'] as String?,
        asapFlag = json['asap_flag'] as String?,
        discount1Amount = json['discount_1_amount'] as String?,
        discount2Amount = json['discount_2_amount'] as String?,
        optionalPaymentMethod = json['optional_payment_method'] as String?,
        optionalPaymentAmount = json['optional_payment_amount'] as String?,
        tranContents = (json['tran_contents'] as Map<String,dynamic>?) != null ? TranContents.fromJson(json['tran_contents'] as Map<String,dynamic>) : null;

  Map<String, dynamic> toJson() => {
    'order_id' : orderId,
    'status' : status,
    'clientFullname' : clientFullname,
    'clientPhone' : clientPhone,
    'clientAddress' : clientAddress,
    'floor' : floor,
    'clientComment' : clientComment,
    'orderPrice' : orderPrice,
    'totalItems' : totalItems,
    'deliveryTime' : deliveryTime,
    'orderTime' : orderTime,
    'paymentMethod' : paymentMethod,
    'payWithAmt' : payWithAmt,
    'deliveryType' : deliveryType,
    'asap_flag' : asapFlag,
    'discount_1_amount' : discount1Amount,
    'discount_2_amount' : discount2Amount,
    'optional_payment_method' : optionalPaymentMethod,
    'optional_payment_amount' : optionalPaymentAmount,
    'tran_contents' : tranContents?.toJson()
  };
}

class TranContents {
  final String? itemCode;
  final String? itemName;
  final String? itemCount;
  final String? itemSize;
  final String? itemDoughType;
  final String? itemComment;
  final String? itemPrice;
  final String? itemDressing;
  final List<dynamic>? itemExtra;

  TranContents({
    this.itemCode,
    this.itemName,
    this.itemCount,
    this.itemSize,
    this.itemDoughType,
    this.itemComment,
    this.itemPrice,
    this.itemDressing,
    this.itemExtra,
  });

  TranContents.fromJson(Map<String, dynamic> json)
      : itemCode = json['itemCode'] as String?,
        itemName = json['itemName'] as String?,
        itemCount = json['itemCount'] as String?,
        itemSize = json['itemSize'] as String?,
        itemDoughType = json['itemDoughType'] as String?,
        itemComment = json['itemComment'] as String?,
        itemPrice = json['itemPrice'] as String?,
        itemDressing = json['itemDressing'] as String?,
        itemExtra = json['itemExtra'] as List?;

  Map<String, dynamic> toJson() => {
    'itemCode' : itemCode,
    'itemName' : itemName,
    'itemCount' : itemCount,
    'itemSize' : itemSize,
    'itemDoughType' : itemDoughType,
    'itemComment' : itemComment,
    'itemPrice' : itemPrice,
    'itemDressing' : itemDressing,
    'itemExtra' : itemExtra
  };
}