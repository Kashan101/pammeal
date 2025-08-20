import 'package:intl/intl.dart';

class Utils {
  static formatPrice(String price) => '\$ ${price.toString()}';
  static formatDate(DateTime date, orderDelieryTime) => DateFormat.yMd().format(date);
}