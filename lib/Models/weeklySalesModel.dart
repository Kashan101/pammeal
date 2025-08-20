class WeeklySales {
  final String? statusCodeHeader;
  final int? totalOrders;
  final int? totalMoney;
  final int? totalPampayMoney;
  final int? totalPaypalMoney;
  final int? totalCashMoney;
  final String? resToken;

  WeeklySales({
    this.statusCodeHeader,
    this.totalOrders,
    this.totalMoney,
    this.totalPampayMoney,
    this.totalPaypalMoney,
    this.totalCashMoney,
    this.resToken,
  });

  WeeklySales.fromJson(Map<String, dynamic> json)
    : statusCodeHeader = json['status_code_header'] as String?,
      totalOrders = json['total_orders'] as int?,
      totalMoney = json['total_money'] as int?,
      totalPampayMoney = json['total_pampay_money'] as int?,
      totalPaypalMoney = json['total_paypal_money'] as int?,
      totalCashMoney = json['total_cash_money'] as int?,
      resToken = json['res_token'] as String?;

  Map<String, dynamic> toJson() => {
    'status_code_header' : statusCodeHeader,
    'total_orders' : totalOrders,
    'total_money' : totalMoney,
    'total_pampay_money' : totalPampayMoney,
    'total_paypal_money' : totalPaypalMoney,
    'total_cash_money' : totalCashMoney,
    'res_token' : resToken
  };
}