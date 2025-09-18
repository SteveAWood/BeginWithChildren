import 'package:BWC/constant/common_imports.dart';

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  final DeleteAccountController deleteController =
      Get.put(DeleteAccountController());
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
        'Delete Account',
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
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(
                    height: AppRes.h10(context) * 3.0,
                  ),
                  Padding(
                    padding: EdgeInsets.all(AppRes.h10(context) * 1.5),
                    child: Column(
                      children: [
                        Text(deleteAccTxt,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.f20W5Cg),

                        // Paassword Text Fields
                        SizedBox(
                          height: AppRes.h10(context) * 3.0,
                        ),
                        customTxtFormField(
                            context, passwordController, 'Password',
                            isPasswordField: true, obscureText: obscurePassword,
                            togglePasswordVisibility: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        }, validator: validatePassword),
                      ],
                    ),
                  ),
                  // Delete Account Button

                  SizedBox(
                    height: AppRes.h10(context) * 3.0,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Obx(() {
                          return deleteController.isLoading.value
                              ? customLoader()
                              : customAppBtn(
                                  btnTxt: 'Delete Account',
                                  btnColor: AppColors.yelloBtnColor,
                                  onPressed: () {
                                    if (formKey.currentState?.validate() ??
                                        false) {
                                      customSheetOrDialog(
                                          context: context,
                                          layout: ButtonLayout.row,
                                          title: 'Delete Account?',
                                          contentTitle: deletPromTxt,
                                          fstBtnTxt: 'No',
                                          onFstPress: () {
                                            Navigator.pop(context);
                                          },
                                          secBtnColors: AppColors.peachBtnColor,
                                          secBtnTxt: ("Delete"),
                                          onSecPress: () {
                                            Navigator.pop(context);
                                            deleteController.deleteUser(context,
                                                passwordController.text);
                                          });
                                    }
                                  },
                                );
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
