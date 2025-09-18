import 'package:BWC/constant/common_imports.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final ChangePasswordController passwordController =
      Get.put(ChangePasswordController());
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController rePasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool obsureCurrentPassword = true;
  bool obscureNewPassword = true;
  bool obscureRePassword = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
        'Change Password',
        const Icon(
          Icons.arrow_back_ios,
          color: AppColors.arrowBackColor,
        ),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: AppRes.h10(context) * 1.0,
              right: AppRes.h10(context) * 1.0,
              bottom: AppRes.h10(context) * 1.0,
              top: AppRes.h10(context) * 2.0,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(AppRes.h10(context) * 1.5),
                    child: Column(
                      children: [
                        SizedBox(height: AppRes.h10(context) * 1.5),
                        customTxtFormField(
                          context,
                          currentPasswordController,
                          'Current Password',
                          isPasswordField: true,
                          obscureText: obsureCurrentPassword,
                          togglePasswordVisibility: () {
                            setState(() {
                              obsureCurrentPassword = !obsureCurrentPassword;
                            });
                          },
                          validator: validatePassword,
                        ),
                        SizedBox(height: AppRes.h10(context) * 1.5),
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
                      ],
                    ),
                  ),
                  SizedBox(
                    height: AppRes.h10(context) * 2.0,
                  ),
                  Obx(() {
                    return passwordController.isLoading.value
                        ? customLoader()
                        : Row(
                            children: [
                              Expanded(
                                child: customAppBtn(
                                  btnTxt: 'Change Password',
                                  btnColor: AppColors.yelloBtnColor,
                                  onPressed: () {
                                    if (formKey.currentState?.validate() ??
                                        false) {
                                      passwordController.changePassword(
                                          context,
                                          currentPasswordController.text,
                                          newPasswordController.text);
                                    }
                                  },
                                ),
                              ),
                            ],
                          );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
