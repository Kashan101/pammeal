import 'package:shared_preferences/shared_preferences.dart';
import 'package:pammeal/service/global.dart' as globals;

class Sharedpref {
  final String? resturentStatusKey = 'stauts';
  final String? newOrderlength ='3';
  setToken(
    String token,
  ) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('token', token);
  }

  removeToken() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('token');
  }

  Future<String> getToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('token') ?? '';
  }

  setResturentStatus(bool value) async {
    final pref = await SharedPreferences.getInstance();

    var valuue = await pref.setBool(resturentStatusKey!, value);
    print('4th ' + valuue.toString());
  }

  Future<bool?> getResturentStatus(String? key) async {
    final pref = await SharedPreferences.getInstance();
    print('get status' + key.toString());
    return await pref.getBool(key!);
  }

  removeResturentStatus(String? key) async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove(key!);
  }
 
}
