import 'package:http/http.dart' as http;
import 'package:BWC/constant/common_imports.dart';

class ChangePasswordController extends GetxController {
  var isLoading = false.obs;

  // Change  Password
  Future<void> changePassword(
    context,
    String currectPassword,
    String newPassword,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> userData = await AppSharedPrefences.getUserData();
    var token = prefs.getString("accessToken");
    var userId = userData['id'];

    final url = '${AppUri.userApi}/$userId';
    try {
      isLoading(true);
      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'currentPassword': currectPassword.trim(),
          'newPassword': newPassword.trim()
        }),
      );
      final responseData = json.decode(response.body);
      print("Status Code: ${response.statusCode} change URL:$url");

      if (response.statusCode == 200) {
        String responseMsg = responseData['message'].toString();
        Navigator.pop(context);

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
        String errorMsg = responseData['message'].toString();

        customSheetOrDialog(
            context: context,
            title: 'Error!!',
            contentTitle: errorMsg,
            onFstPress: () {
              Navigator.pop(context);
            });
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
