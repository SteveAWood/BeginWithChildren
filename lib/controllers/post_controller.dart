import 'package:http/http.dart' as http;
import 'package:BWC/constant/common_imports.dart';

class Postcontroller extends GetxController {
  var isLoading = false.obs;
  var mainPosts = <Map<String, dynamic>>[].obs;
  var subPosts = <Map<String, dynamic>>[].obs;

  Future<void> fetchMainPost() async {
    isLoading(true);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("accessToken");

    const url = AppUri.postData;
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      print("Status Code: ${response.statusCode} fetchMainPost URL:$url");
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        mainPosts.value = List<Map<String, dynamic>>.from(responseData);
      } else {
        print('Failed to load user data');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchSubPost(postId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("accessToken");
    final url = "${AppUri.getPostsByPostId}/$postId";

    try {
      isLoading(true);
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'id': postId,
        }),
      );

      final responseData = json.decode(response.body);
      print("Response from old Api");
      print(responseData);

      // Handle response
      if (response.statusCode == 200) {
        subPosts.value = List<Map<String, dynamic>>.from(responseData['subPosts']);
      } else {
        String errorMsg = responseData['message'];
        print(errorMsg);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchMainPostByUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> userData = await AppSharedPrefences.getUserData();
    var token = prefs.getString("accessToken");
    // Access the nested user ID
    var userId = userData['id'];
    final url = AppUri.mainPostDataByUserId(userId: userId);

    try {
      isLoading(true);
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      print("Status Code: ${response.statusCode} fetchMainPostByUserId URL:$url");

      final responseData = json.decode(response.body);

      // Handle response
      if (response.statusCode == 200) {
        // subPosts.value = List<Map<String, dynamic>>.from(responseData['subPosts']);
        mainPosts.value = List<Map<String, dynamic>>.from(responseData);
      } else {
        String errorMsg = responseData['message'];
        print(errorMsg);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchSubPostByUserId(postId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> userData = await AppSharedPrefences.getUserData();

    var token = prefs.getString("accessToken");
    // Access the nested user ID
    var userId = userData['id'];
    final url = AppUri.subPostDataByUserId(userId: userId, subPostId: postId);

    try {
      isLoading(true);
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      print("Status Code: ${response.statusCode} fetchSubPostByUserId URL:$url");
      final responseData = json.decode(response.body);
      print("New Api Data");
      print(responseData);
      print(token);

      // Handle response
      if (response.statusCode == 200) {
        subPosts.value = List<Map<String, dynamic>>.from(responseData['subPosts']);
      } else {
        String errorMsg = responseData['message'];
        print(errorMsg);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}
