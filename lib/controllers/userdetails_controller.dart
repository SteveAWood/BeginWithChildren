import 'package:http/http.dart' as http;
import 'package:BWC/constant/common_imports.dart';

class UserDetailsController extends GetxController {
  var isLoading = false.obs;
  var user = {}.obs;
  var appIntroDetails = {}.obs;
  var enrollmentFaq = {}.obs;
  Future<void> updateUserDetails(
    BuildContext context, {
    String? firstName,
    String? lastName,
    String? phone,
    String? address,
    String? city,
    String? childBirth,
    String? state,
    bool? isOtpReceived,
    bool navigateAfterUpdate = false,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> userData = await AppSharedPrefences.getUserData();
    var token = prefs.getString("accessToken");

    // Access the nested user ID
    var userId = userData['id'];

    final url = '${AppUri.userApi}/$userId';

    try {
      isLoading(true);

      Map<String, dynamic> requestBody = {
        'detailProvided': true,
      };

      if (firstName != null) requestBody['firstName'] = firstName.trim();
      if (lastName != null) requestBody['lastName'] = lastName.trim();
      if (phone != null) requestBody['phone'] = phone.trim();
      if (address != null) requestBody['address'] = address.trim();
      if (city != null) requestBody['city'] = city.trim();
      if (state != null) requestBody['state'] = state.trim();
      if (childBirth != null) requestBody['childBirth'] = childBirth.trim();
      if (isOtpReceived != null) {
        requestBody['IsOtpReceive'] = isOtpReceived;
      }

      print("Request Body=========>: ${jsonEncode(requestBody)}");

      final response = await http.patch(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      final responseData = json.decode(response.body);
      print("Status Code: ${response.statusCode} update URL:$url");

      // Handle response
      if (response.statusCode == 200) {
        String responseMsg = responseData['message'].toString();

        if (navigateAfterUpdate) {
          Navigator.of(context).pushAndRemoveUntil(
            customRoute(const HomePage()),
            (Route<dynamic> route) => false,
          );
        } else {
          customSheetOrDialog(
              context: context,
              title: 'Successfully Updated',
              contentTitle: responseMsg.toString(),
              layout: navigateAfterUpdate == false
                  ? ButtonLayout.single
                  : ButtonLayout.none,
              onFstPress: () {
                Navigator.pop(context);
              });
        }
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
        print(errorMsg);
        customSheetOrDialog(
          context: context,
          title: 'Error!!',
          contentTitle: errorMsg.toString(),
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

  Future<void> fetchUserData({
    context,
    bool navigateAfterUpdate = false,
  }) async {
    isLoading(true); // Show loading indicator while fetching data
    SharedPreferences prefs = await SharedPreferences.getInstance();

    Map<String, dynamic> userData = await AppSharedPrefences.getUserData();
    var token = prefs.getString("accessToken");

    // Access the nested user ID
    var userId = userData['id'];

    final url = '${AppUri.userApi}/$userId';
    try {
      // Make GET request with Authorization header
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      // Check if the request was successful
      print("Status Code: ${response.statusCode} Fetch URL:$url");
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        user.value = responseData['user'];

        if (user['detailProvided'] == true) {
          if (navigateAfterUpdate) {
            Navigator.of(context).pushAndRemoveUntil(
              customRoute(const HomePage()),
              (Route<dynamic> route) => false,
            );
          }
        }
      } else {
        print('Failed to load user data');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchIntorData() async {
    isLoading(true);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("accessToken");

    const url = AppUri.getIntro;
    try {
      // Make GET request with Authorization header
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      // Check if the request was successful
      print("Status Code: ${response.statusCode} Fetch intro URL:$url");

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        appIntroDetails.value = responseData['data'];
      } else {
        print('Failed to load user data');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchEntrollmentFAQ() async {
    isLoading(true);

    const url = AppUri.getEnrollmentFAQ;

    try {
      // Make GET request with Authorization header
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      // Check if the request was successful
      print("Status Code: ${response.statusCode} Fetch URL:$url");
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        enrollmentFaq.value = responseData['data'];
      } else {
        print('Failed to load user data');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }
}
