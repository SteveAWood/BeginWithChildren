import 'package:BWC/constant/common_imports.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final AuthController authController = Get.put(AuthController());

  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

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
              padding: EdgeInsets.only(
                  left: AppRes.h10(context) * 3.0,
                  right: AppRes.h10(context) * 3.0,
                  top: AppRes.h10(context) * 2.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios,
                            size: 20,
                            color: Color(0xff686868),
                          ),
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Forgot Password',
                                style: AppTextStyles.f24W6Cb,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Reset your password ',
                      style: AppTextStyles.subHeading,
                    ),
                    SizedBox(height: AppRes.h10(context) * 5.0),
                    customTxtFormField(context, emailController, 'Email',
                        validator: validateEmail),
                    SizedBox(height: AppRes.h10(context) * 4.0),
                    Obx(() {
                      return authController.isLoading.value
                          ? customLoader()
                          : Row(
                              children: [
                                Expanded(
                                  child: customAppBtn(
                                      btnTxt: 'Reset Password',
                                      btnColor: AppColors.yelloBtnColor,
                                      onPressed: () {
                                        if (formKey.currentState?.validate() ??
                                            false) {
                                          authController.forgetAuth(
                                              context, emailController.text);
                                        }
                                      }),
                                )
                              ],
                            );
                    }),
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
