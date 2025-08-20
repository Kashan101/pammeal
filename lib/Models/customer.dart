class Customer {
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
  const Customer({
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
  });
}