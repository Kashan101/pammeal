import 'package:pammeal/Constants/globals.dart' as globals;
import 'package:flutter/cupertino.dart';
import 'package:pammeal/service/service.dart';

class ApiRepo extends ChangeNotifier {
  Services services = Services();

  Future<List<dynamic>?> fetchApiListOrder(
    String orderType,
  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=get_new_tran=$orderType',
          formData: []);
      if (response != null) {
        List<dynamic>? newList;
        newList = response;

        // print("----------123------------");
        // print(newList![0]);
        // print("-----------456-----------");

        return newList;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }



  // Future<List<dynamic>?> fetchRecievedOrderAndTime(
  //   String orderType,
  //   String timeNeeded,
  //   String orderId,
  // ) async {
  //   try {
  //     var response = await services.getResponse(
  //         url:
  //         formData: []);
  //     if (response != null) {
  //       List<dynamic>? allOrders;
  //       allOrders = response;

  //       // print("----------123-- $orderType----------");
  //       // print(allOrders);
  //       // print("-----------456-----------");

  //       return allOrders;
  //     } else {
  //       return null;
  //     }
  //   } catch (e) {
  //     return null;
  //   }
    
  // } 

  Future<List<dynamic>?> fetchAllOrderList(
    String orderType,
  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=get_tran_list&tran_type=$orderType',
          formData: []);
      if (response != null) {
        List<dynamic>? allOrders;
        allOrders = response;

        // print("----------123-- $orderType----------");
        // print(allOrders);
        // print("-----------456-----------");

        return allOrders;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }
  
  Future fetchWeeklySales(
  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=get_weekly_sale',
          formData: []);
      if (response != null) {
       
         response;

        // print("----------123------------");
        // print('weekly sales are'+response.toString());
        // print("-----------456-----------");

        return response;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }


   Future fetchDailySales(
  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=get_daily_sale',
          formData: []);
      if (response != null) {
       
         response;

        // print("----------123------------");
        // print('Daily sales are'+response.toString());
        // print("-----------456-----------");

        return response;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }
 
  Future isReceivedUpdatedStatus(
  String orderId

  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=update_is_received_flag&order_id=$orderId',
          formData: []);
      if (response != null) {
       
         response;

        // print("----------123------------");
        // print('Daily sales are'+response.toString());
        // print("-----------456-----------");

        return response;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }



 Future fetchRestaurantStatus(
  String resturantStatus
  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=change_restaurant_status&res_status=$resturantStatus',
          formData: []);
      if (response != null) {

        // print("----------123------------");
        // print('is open or close'+response.toString());
        // print("-----------456-----------");

        return response;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }
   Future fetchStuckOrders() async {
    try {
      
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=register_device',
          formData: []);
      if (response != null) {

        print("----------123------------");
        print('fetch Stuck Orders........' +response.toString());
        print('global token.................'+   globals.reqToken.toString());
        print("-----------456-----------");

        return response;
      } else {
        return null;
      }
    } catch (e) {
      print('my satus............'+ e.toString());
      return null;
    }
    
  }
Future fetchNotificationStatus(
  String notificationStatus,String orderId
  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=update_nofitification_flag&order_id=$orderId&notifyflag=$notificationStatus',
          formData: []);
      if (response != null) {

        // print("----------123------------");
        // print('Status Updated'+response.toString());
        // print("-----------456-----------");

        return response;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }
  Future updateOrderStatus(
  String orderStuts,String orderId
  ) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=change_tran_status&order_id=$orderId&order_status=$orderStuts',
          formData: []);
      if (response != null) {

        print("----------123------------");
        print('Status Received'+response.toString());
        print("-----------456-----------");

        return response;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
    
  }


  Future fetchOrderTimeExtent( String orderId) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=extend_tran_time&order_id=$orderId&order_time_extend=10',
          formData: []);
      if (response != null) {
        if (response['response'] == 'success') {
          // print("----------123------------");
          // print(response);
          // print("-----------456-----------");
          // debugPrint("Time extent........."+response);
          return response;
        }
        return null;
      }
      return null;
    } catch (e) {
      return null;
    }
    
  }
   Future fetchOrderReduceTime( String orderId) async {
    try {
      var response = await services.getResponse(
          url:
              'https://www.pammeal.de/pamAPI?api_key=PAMMEAL-20FF30E3A40-50TT30&res_token=${globals.reqToken}&func=reduce_tran_time&order_id=$orderId&order_time_extend=10',
          formData: []);
      if (response != null) {
        if (response['response'] == 'success') {
          // print("----------123------------");
          // print(response);
          // print("-----------456-----------");
          // debugPrint("Time Reduce........."+response);
          return response;
        }
        return null;
      }
      return null;
    } catch (e) {
      return null;
    }
    
  }
}

