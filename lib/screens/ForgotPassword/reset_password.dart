import 'package:BWC/constant/common_imports.dart';

class ResetPasswordPage extends StatefulWidget {
  final dynamic email;
  final dynamic otp;
  const ResetPasswordPage({super.key, required this.email, required this.otp});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final AuthController authController = Get.put(AuthController());

  final emailController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController rePasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool obscureNewPassword = true;
  bool obscureRePassword = true;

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
                                'Reset Password',
                                style: AppTextStyles.f24W6Cb,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppRes.h10(context) * 5.5),
                    customTxtFormField(
                      context,
                      newPasswordController,
                      'New Password',
                      isPasswordField: true,
                      obscureText: obscureNewPassword,
                      togglePasswordVisibility: () {
                        setState(() {
                          obscureNewPassword = !obscureNewPassword;
                        });
                      },
                      validator: validatePassword,
                    ),
                    SizedBox(height: AppRes.h10(context) * 1.5),
                    customTxtFormField(
                      context,
                      rePasswordController,
                      'Re-type Password',
                      isPasswordField: true,
                      obscureText: obscureRePassword,
                      togglePasswordVisibility: () {
                        setState(() {
                          obscureRePassword = !obscureRePassword;
                        });
                      },
                      validator: (value) => validateConfirmPassword(
                          value, newPasswordController.text),
                    ),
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
                                          authController.resetPasswordAuth(
                                            context,
                                            widget.email.toString(),
                                            newPasswordController.text,
                                            widget.otp.toString(),
                                          );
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
