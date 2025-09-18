import 'package:BWC/constant/common_imports.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthController authController = Get.put(AuthController());
  final formKey = GlobalKey<FormState>();
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(left: AppRes.h10(context) * 3.0, right: AppRes.h10(context) * 3.0, top: AppRes.h10(context) * 2.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    Image.asset(AppAssets.loginLogo),
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    Text(welcomBckTxt, style: AppTextStyles.mainHeading),
                    Text(loginHeadTxt, style: AppTextStyles.subHeading),

                    // Email Address TextField
                    SizedBox(height: AppRes.h10(context) * 5.0),
                    customTxtFormField(context, emailController, emailUsernameTxt, validator: validateInput),

                    // Password TextField
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    customTxtFormField(context, passwordController, passTxt, isDone: true, isPasswordField: true, obscureText: obscurePassword, togglePasswordVisibility: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    }, validator: validatePassword),
                    SizedBox(height: AppRes.h10(context) * 0.5),

                    // Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.of(context).push(customRoute(const ForgotPasswordPage()));
                          },
                          child: Text(forgetPass, style: AppTextStyles.f12W4CWB),
                        ),
                      ],
                    ),
                    SizedBox(height: AppRes.h10(context) * 4.0),
                    Row(
                      children: [
                        Expanded(
                          child: Obx(() {
                            return authController.isLoading.value
                                ? customLoader()
                                : customAppBtn(
                                    btnTxt: loginTxt,
                                    btnColor: AppColors.yelloBtnColor,
                                    onPressed: () {
                                      //------------OPTIONS------------
                                      String userEmail;
                                      emailController.text.isPhoneNumber;
                                      if (emailController.text.isEmail) {
                                        userEmail = emailController.text.toLowerCase().trim();
                                      } else {
                                        userEmail = emailController.text;
                                      }
                                      if (formKey.currentState?.validate() ?? false) {
                                        authController.loginAuth(
                                          context,
                                          userEmail,
                                          passwordController.text,
                                        );
                                      }
                                    });
                          }),
                        ),
                      ],
                    ),
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    Text('OR', style: AppTextStyles.subHeading),
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(text: accountTxt, style: AppTextStyles.f14W4Cb),
                          TextSpan(
                            text: signupTxt,
                            style: AppTextStyles.f14WbCP,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.of(context).push(customRoute(const Registrationpage()));
                              },
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
