class OrderCompleted {
  final String? statusCodeHeader;
  final String? orderId;
  final String? orderStatus;
  final String? orderPrice;
  final String? orderTotalItems;
  final String? orderDelieryTime;
  final String? orderTime;
  final String? orderPaymentMethod;
  final String? orderPayWith;
  final String? orderDeliveryType;
  final String? orderAsapFlag;
  final String? orderDiscount1Amount;
  final String? orderDiscount2Amount;
  final String? orderOptionalPaymentMethod;
  final String? orderOptionalPaymentAmount;
  final String? clientName;
  final String? clientPhone;
  final String? clientAddress;
  final String? clientFloor;
  final String? clientComment;
  final OrderContents? orderContents;

  OrderCompleted({
    this.statusCodeHeader,
    this.orderId,
    this.orderStatus,
    this.orderPrice,
    this.orderTotalItems,
    this.orderDelieryTime,
    this.orderTime,
    this.orderPaymentMethod,
    this.orderPayWith,
    this.orderDeliveryType,
    this.orderAsapFlag,
    this.orderDiscount1Amount,
    this.orderDiscount2Amount,
    this.orderOptionalPaymentMethod,
    this.orderOptionalPaymentAmount,
    this.clientName,
    this.clientPhone,
    this.clientAddress,
    this.clientFloor,
    this.clientComment,
    this.orderContents,
  });

  OrderCompleted.fromJson(Map<String, dynamic> json)
      : statusCodeHeader = json['status_code_header'] as String?,
        orderId = json['order_id'] as String?,
        orderStatus = json['order_status'] as String?,
        orderPrice = json['order_price'] as String?,
        orderTotalItems = json['order_total_items'] as String?,
        orderDelieryTime = json['order_deliery_time'] as String?,
        orderTime = json['order_time'] as String?,
        orderPaymentMethod = json['order_payment_method'] as String?,
        orderPayWith = json['order_pay_with'] as String?,
        orderDeliveryType = json['order_delivery_type'] as String?,
        orderAsapFlag = json['order_asap_flag'] as String?,
        orderDiscount1Amount = json['order_discount_1_amount'] as String?,
        orderDiscount2Amount = json['order_discount_2_amount'] as String?,
        orderOptionalPaymentMethod = json['order_optional_payment_method'] as String?,
        orderOptionalPaymentAmount = json['order_optional_payment_amount'] as String?,
        clientName = json['client_name'] as String?,
        clientPhone = json['client_phone'] as String?,
        clientAddress = json['client_address'] as String?,
        clientFloor = json['client_floor'] as String?,
        clientComment = json['client_comment'] as String?,
        orderContents = (json['order_contents'] as Map<String,dynamic>?) != null ? OrderContents.fromJson(json['order_contents'] as Map<String,dynamic>) : null;

  Map<String, dynamic> toJson() => {
    'status_code_header' : statusCodeHeader,
    'order_id' : orderId,
    'order_status' : orderStatus,
    'order_price' : orderPrice,
    'order_total_items' : orderTotalItems,
    'order_deliery_time' : orderDelieryTime,
    'order_time' : orderTime,
    'order_payment_method' : orderPaymentMethod,
    'order_pay_with' : orderPayWith,
    'order_delivery_type' : orderDeliveryType,
    'order_asap_flag' : orderAsapFlag,
    'order_discount_1_amount' : orderDiscount1Amount,
    'order_discount_2_amount' : orderDiscount2Amount,
    'order_optional_payment_method' : orderOptionalPaymentMethod,
    'order_optional_payment_amount' : orderOptionalPaymentAmount,
    'client_name' : clientName,
    'client_phone' : clientPhone,
    'client_address' : clientAddress,
    'client_floor' : clientFloor,
    'client_comment' : clientComment,
    'order_contents' : orderContents?.toJson()
  };
}

class OrderContents {
  final String? itemCode;
  final String? itemName;
  final String? itemCount;
  final String? itemSize;
  final String? itemDoughType;
  final String? itemComment;
  final String? itemPrice;
  final List<dynamic>? itemExtra;

  OrderContents({
    this.itemCode,
    this.itemName,
    this.itemCount,
    this.itemSize,
    this.itemDoughType,
    this.itemComment,
    this.itemPrice,
    this.itemExtra,
  });

  OrderContents.fromJson(Map<String, dynamic> json)
      : itemCode = json['item_code'] as String?,
        itemName = json['item_name'] as String?,
        itemCount = json['item_count'] as String?,
        itemSize = json['item_size'] as String?,
        itemDoughType = json['item_dough_type'] as String?,
        itemComment = json['item_comment'] as String?,
        itemPrice = json['item_price'] as String?,
        itemExtra = json['item_extra'] as List?;

  Map<String, dynamic> toJson() => {
    'item_code' : itemCode,
    'item_name' : itemName,
    'item_count' : itemCount,
    'item_size' : itemSize,
    'item_dough_type' : itemDoughType,
    'item_comment' : itemComment,
    'item_price' : itemPrice,
    'item_extra' : itemExtra
  };
}