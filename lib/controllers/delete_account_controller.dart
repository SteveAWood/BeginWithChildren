import 'package:http/http.dart' as http;
import 'package:BWC/constant/common_imports.dart';

class DeleteAccountController extends GetxController {
  var isLoading = false.obs;

  // Registration Authentication
  Future<void> deleteUser(
    context,
    String password,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> userData = await AppSharedPrefences.getUserData();
    var token = prefs.getString("accessToken");
    var userId = userData['id'];

    final url = '${AppUri.userApi}/$userId';
    try {
      isLoading(true);
      final response = await http.delete(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'password': password.trim(),
        }),
      );

      print("Status Code: ${response.statusCode} Delete user URL:$url");

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        String responseMsg = responseData['message'].toString();
        prefs.remove('accessToken');
        Navigator.of(context).pushAndRemoveUntil(
          customRoute(const Splashpage()),
          (Route<dynamic> route) => false,
        );

        customSheetOrDialog(
          context: context,
          title: 'Successfully',
          contentTitle: responseMsg,
          layout: ButtonLayout.none,
        );
      } else if (response.statusCode == 404) {
        String responseMsg = responseData['message'].toString();
        prefs.remove('accessToken');
        Navigator.of(context).pushAndRemoveUntil(
          customRoute(const Splashpage()),
          (Route<dynamic> route) => false,
        );

        customSheetOrDialog(
          context: context,
          title: 'Error',
          contentTitle: responseMsg,
          layout: ButtonLayout.none,
        );
      } else {
        String errorMsg = responseData['message'];
        customSheetOrDialog(
            context: context,
            title: 'Error!!',
            contentTitle: errorMsg,
            onFstPress: () {
              Navigator.pop(context);
            });
        print('else :$errorMsg');
      }
    } catch (e) {
      customSheetOrDialog(
          context: context,
          title: 'Error!!',
          contentTitle: catchErrorsTxt,
          onFstPress: () {
            Navigator.pop(context);
          });
    } finally {
      isLoading(false);
    }
  }
}
