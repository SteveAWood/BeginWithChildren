import 'package:http/http.dart' as http;
import 'package:BWC/constant/common_imports.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  // Registriton Authentication

  Future<void> registrationAuth({
    required BuildContext context,
    required String username,
    required String email,
    required String password,
    required String enrollmentSource,
    String? hospitalName = "",
    String? volunteerID,
    var dateofBirth,
    String? zipCode,
    String? country,
  }) async {
    const url = AppUri.registerUrl;

    try {
      isLoading(true);

      // Fetch the FCM token
      String? fcmToken = await FirebaseMessaging.instance.getToken();
      print('FCM Token: $fcmToken');
      // print(locationHistory);

      Map<String, dynamic> userLocationData = {
        "name": "",
        "street": "",
        "isoCountryCode": "",
        "country": country,
        "postalCode": zipCode,
        "administrativeArea": "",
        "subAdministrativeArea": "",
        "locality": "",
        "subLocality": "",
        "thoroughfare": "",
        "subThoroughfare": "",
      };

      // ✅ Build the request body dynamically
      Map<String, dynamic> body = {
        'username': username,
        'email': email.toLowerCase().trim(),
        'password': password.trim(),
        'enrollmentSource': enrollmentSource.trim(),
        'childBirth': dateofBirth.toString(),
        'Token': fcmToken,
        'userLocationData': userLocationData,
      };

      // print(jsonEncode(body));

      if (hospitalName?.trim().isNotEmpty ?? false) {
        body['hospitalName'] = hospitalName!.trim();
      }
      if (volunteerID?.trim().isNotEmpty ?? false) {
        body['volunteerId'] = volunteerID!.trim();
      }

      //  Make the API request
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      print("Status Code: ${response.statusCode} Fetch URL:$url");
      print("Response Error ${response.body}");
      final responseData = json.decode(response.body);

      if (response.statusCode == 201 && responseData['user'] != null) {
        Navigator.pop(context);

        String successMessage = responseData['message'].toString();
        customSheetOrDialog(
            context: context,
            title: 'Successfully Registered',
            contentTitle: successMessage,
            layout: ButtonLayout.none);
      } else {
        String errorMsg = responseData['message'].toString();
        customSheetOrDialog(
          context: context,
          title: 'Error!!',
          contentTitle: errorMsg,
          onFstPress: () {
            Navigator.pop(context);
          },
        );
      }
    } catch (e) {
      customSheetOrDialog(
        context: context,
        title: 'Error!!',
        contentTitle: catchErrorsTxt,
        onFstPress: () {
          Navigator.pop(context);
        },
      );
    } finally {
      isLoading(false);
    }
  }

  // Login Authentication
  Future<void> loginAuth(
    context,
    String emailOrUsername,
    String password,
  ) async {
    try {
      isLoading(true);
      const url = AppUri.loginUrl;

      // Fetch the FCM token
      String? fcmToken = await FirebaseMessaging.instance.getToken();
      print('FCM Token: $fcmToken');

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': emailOrUsername.trim(),
          'password': password.trim(),
          'Token': fcmToken.toString()
        }),
      );
      print("Status Code: ${response.statusCode} Login URL:$url");
      print("Error Login ${response.body}");

      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        bool detailProvided = data['user']['detailProvided'] ?? false;

        //  Correct token extraction
        String accessToken = data['tokens']['access']['token'];
        String refreshToken = data['tokens']['refresh']['token'];

        //  Save tokens using Shared Preferences
        await AppSharedPrefences.setLoginToken(accessToken);
        await AppSharedPrefences.setRefreshToken(refreshToken);
        await AppSharedPrefences.setUserData(data['user']);
        print("UserId in Login ${data['user']}");

        // Navigate to the intro page
        if (!detailProvided) {
          Navigator.of(context).pushAndRemoveUntil(
            customRoute(const IntorPage()),
            (Route<dynamic> route) => false,
          );
        } else {
          Navigator.of(context).pushAndRemoveUntil(
            customRoute(const HomePage()),
            (Route<dynamic> route) => false,
          );
        }
      } else {
        final responseMsg =
            json.decode(response.body)['message'] ?? 'Invalid credentials';

        customSheetOrDialog(
            context: context,
            title: 'Error!!',
            contentTitle: '$responseMsg',
            onFstPress: () {
              Navigator.pop(context);
            });
      }
    } catch (e) {
      print(e);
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

  // forget Authentication
  Future<void> forgetAuth(
    context,
    String email,
  ) async {
    try {
      print("---------------->");
      isLoading(true);
      const url = AppUri.forgotPasswordUrl;
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.trim(),
        }),
      );

      print("Status Code: ${response.statusCode} Forget URL:$url");

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        String successMessage = responseData['message'].toString();

        Navigator.of(context).push(
          customRoute(OptVerificationPage(
            email: email,
          )),
        );

        // Navigator.of(context).push(
        //   customRoute(ResetPasswordPage(
        //     email: email,
        //   )),
        // );

        customSheetOrDialog(
            context: context,
            title: 'OTP',
            contentTitle: successMessage,
            onFstPress: () {
              Navigator.pop(context);
            });
      } else {
        final responseMsg =
            json.decode(response.body)['message'] ?? 'Invalid credentials';

        customSheetOrDialog(
            context: context,
            title: 'Error!!',
            contentTitle: '$responseMsg',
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

  // OTP Verification Authentication
  Future<void> otpVerifyAuth(
    context,
    String email,
    String otp,
  ) async {
    try {
      isLoading(true);
      const url = AppUri.otpVerification;
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.trim(),
          'otp': otp.trim(),
        }),
      );

      print("Status Code: ${response.statusCode} Otp verify URL:$url");

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        String successMessage = responseData['message'].toString();
        print(successMessage);

        Navigator.of(context).pushReplacement(
          customRoute(ResetPasswordPage(email: email, otp: otp)),
        );
      } else {
        final responseMsg =
            json.decode(response.body)['message'] ?? 'Invalid credentials';

        customSheetOrDialog(
            context: context,
            title: 'Error!!',
            contentTitle: '$responseMsg',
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

  // Reset Password Authentication
  Future<void> resetPasswordAuth(
    context,
    String email,
    String newPassword,
    String otp,
  ) async {
    try {
      isLoading(true);
      const url = AppUri.resetPassword;
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.trim(),
          'newPassword': newPassword.trim(),
          'otp': otp.trim(),
        }),
      );

      print("Status Code: ${response.statusCode} Reset Password URL:$url");

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        String successMessage = responseData['message'].toString();

        Navigator.of(context).pushAndRemoveUntil(
          customRoute(const Loginpage()),
          (Route<dynamic> route) => false,
        );

        customSheetOrDialog(
            context: context,
            title: 'Successfully',
            contentTitle: successMessage,
            layout: ButtonLayout.none);
      } else {
        final responseMsg =
            json.decode(response.body)['message'] ?? 'Invalid credentials';

        customSheetOrDialog(
            context: context,
            title: 'Error!!',
            contentTitle: '$responseMsg',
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

  // Logout Password Authentication
  Future<void> logoutAuth(
    context,
  ) async {
    try {
      Map<String, dynamic> userData = await AppSharedPrefences.getUserData();
      var email = userData['email'];
      isLoading(true);
      const url = AppUri.logout;
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.trim(),
        }),
      );

      print("Status Code: ${response.statusCode} Logout URL:$url");
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.remove('accessToken');
        String successMessage = responseData['message'].toString();
        print(successMessage.toString());

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const Loginpage()),
          (Route<dynamic> route) => false,
        );
      } else {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.remove('accessToken');
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const Loginpage()),
          (Route<dynamic> route) => false,
        );
        // final responseMsg = json.decode(response.body)['message'] ?? 'Error';

        // customSheetOrDialog(
        //     context: context,
        //     title: 'Error!!',
        //     contentTitle: '$responseMsg',
        //     onFstPress: () {
        //       Navigator.pop(context);
        //     });
      }
    } catch (e) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.remove('accessToken');
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const Loginpage()),
        (Route<dynamic> route) => false,
      );
    } finally {
      isLoading(false);
    }
  }
}
