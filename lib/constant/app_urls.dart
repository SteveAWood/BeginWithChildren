class AppUri {
  static const privacyPolicyUrl = "https://wppf-bwc.herokuapp.com/privacy_policy.html";
  static const termsConditionUrl = "https://wppf-bwc.herokuapp.com/terms_and_conditions.html";

  // Production
  //static const baseUrl = 'http://18.119.101.23';
  static const baseUrl = 'http://52.53.215.18';

  // APP API URL

  static const loginUrl = '$baseUrl/v1/auth/login';
  static const registerUrl = '$baseUrl/v1/auth/register';
  static const forgotPasswordUrl = '$baseUrl/v1/auth/forgot-password';
  static const resetPassword = '$baseUrl/v1/auth/reset-password';
  static const otpVerification = '$baseUrl/v1/auth/verify-otp';
  static const logout = '$baseUrl/v1/auth/sign-out';

  static const userApi = '$baseUrl/v1/users';
  static const postData = '$baseUrl/v1/posts';
  static const getPostsByPostId = '$baseUrl/v1/posts';
  static const getIntro = '$baseUrl/v1/intro';
  static const getEnrollmentFAQ = '$baseUrl/v1/enrollment-faq';
  // Posts Data by User Id
  // static const mainPostDataByUserId = '$baseUrl/v1/posts/app';
  static String mainPostDataByUserId({required int userId}) {
    return '$baseUrl/v1/posts/app/$userId';
  }

  static String subPostDataByUserId({required userId, required subPostId}) {
    return '$baseUrl/v1/posts/$userId/sub-post/$subPostId';
  }
}
