import 'package:BWC/constant/common_imports.dart';

class OptVerificationPage extends StatefulWidget {
  final dynamic email;
  const OptVerificationPage({super.key, required this.email});

  @override
  State<OptVerificationPage> createState() => _OptVerificationPageState();
}

class _OptVerificationPageState extends State<OptVerificationPage> {
  final AuthController authController = Get.put(AuthController());

  final emailController = TextEditingController();

  final TextEditingController otpController = TextEditingController();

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
                                'OTP Verificaiton',
                                style: AppTextStyles.f24W6Cb,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text(otpTxt, style: AppTextStyles.subHeading),
                    SizedBox(height: AppRes.h10(context) * 5.0),
                    PinCodeTextField(
                      appContext: context,
                      length: 6,
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      textStyle: AppTextStyles.f14W4Cb,
                      onChanged: (value) {},
                      pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(5),
                          fieldHeight: 40,
                          fieldWidth: 40,
                          activeColor: AppColors.txtFieldBorderColor,
                          inactiveColor: Colors.grey.shade400,
                          selectedColor: AppColors.txtFieldBorderColor),
                    ),
                    SizedBox(height: AppRes.h10(context) * 4.0),
                    Obx(() {
                      return authController.isLoading.value
                          ? customLoader()
                          : Row(
                              children: [
                                Expanded(
                                  child: customAppBtn(
                                      btnTxt: 'OTP Verification',
                                      btnColor: AppColors.yelloBtnColor,
                                      onPressed: () {
                                        if (formKey.currentState?.validate() ??
                                            false) {
                                          authController.otpVerifyAuth(
                                              context,
                                              widget.email.toString(),
                                              otpController.text);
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
