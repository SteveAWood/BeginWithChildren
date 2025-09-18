import 'package:BWC/constant/common_imports.dart';

class AppSharedPrefences {
  //-------------USER TOKEN------------------------//
  static String getAccToken = '';
  static String getRefToken = '';

  //----------------Set/GET ACCESS TOKEN------------------------//
  static setLoginToken(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('accessToken', token);
  }

  static getLoginToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    getAccToken = pref.getString('accessToken')!;
    print("saved token $getAccToken");
  }
  //----------------Set/GET Refresh TOKEN------------------------//

  static setRefreshToken(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('refreshToken', token);
    print("saved refreshToken $token");
  }

  static getRefreshToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    getRefToken = pref.getString('refreshToken')!;
  }

  // Set/Get User Data
  static Future<void> setUserData(Map<String, dynamic> userData) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('userData', jsonEncode(userData));
    print("saved userData ${jsonEncode(userData)}");
  }

  static Future<Map<String, dynamic>> getUserData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? userDataString = pref.getString('userData');
    if (userDataString != null) {
      return jsonDecode(userDataString);
    }
    return {};
  }


  static Future<void> setCounter(int count) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('noThanksCounter', count);
  }

  static Future<int> getCounter() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('noThanksCounter') ?? 0;
  }


}
