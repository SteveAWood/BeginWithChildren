import 'package:BWC/constant/common_imports.dart';

class IntorPage extends StatefulWidget {
  const IntorPage({super.key});

  @override
  State<IntorPage> createState() => _IntorPageState();
}

class _IntorPageState extends State<IntorPage> {
  final UserDetailsController userController = Get.put(UserDetailsController());
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  String? selectedState;
  final TextEditingController phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isOtpReceived = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      userController.fetchUserData(context: context, navigateAfterUpdate: true);
      userController.fetchIntorData();
      checkCounter();
    });
  }

  void checkCounter() async {
    int counter = await AppSharedPrefences.getCounter();
    print('the initial counter is:  $counter');
    counter++;
    await AppSharedPrefences.setCounter(counter);
    if (counter > 2) {
      userController.updateUserDetails(
        context,
        navigateAfterUpdate: false,
      );
      await AppSharedPrefences.setCounter(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Obx(() {
          final item = userController.appIntroDetails;

          return userController.isLoading.value
              ? customLoader()
              : SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: AppRes.h10(context) * 2.0,
                      right: AppRes.h10(context) * 2.0,
                      bottom: AppRes.h10(context) * 1.0,
                      top: AppRes.h10(context) * 2.0,
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        children: [
                          SizedBox(
                            height: AppRes.h10(context) * 5.0,
                          ),

                          HtmlWidget(
                            onLoadingBuilder:
                                (context, element, loadingProgress) {
                              return SizedBox(
                                  height: AppRes.h10(context) * 50.0,
                                  child: customLoaderDeatilsShimmer());
                            },
                            item['content'] ?? " ",
                          ),

                          SizedBox(
                            height: AppRes.h10(context) * 0.5,
                          ),

                          // Phone Number Fields

                          customTxtFormField(
                              context, phoneController, 'Phone Number',
                              isNumberOnly: true, validator: validatePhone),

                          // ✅ Checkbox Row
                          Row(
                            children: [
                              Checkbox(
                                value: isOtpReceived,
                                onChanged: (value) {
                                  setState(() {
                                    isOtpReceived = value ?? false;
                                  });
                                },
                              ),
                              Expanded(
                                child: Text(
                                  "I OPT not to receive text messages.",
                                  style: AppTextStyles.f12W4CWB.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          Text(
                            "The foundation will use these communication tools to develop mutual friendships in parenting.",
                            style: AppTextStyles.f12W4CWB.copyWith(
                                color: Colors.blue[900],
                                fontWeight: FontWeight.bold),
                          ),

                          SizedBox(
                            height: AppRes.h10(context) * 3.0,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: customAppBtn(
                                  btnTxt: 'No, Thanks!',
                                  btnColor: AppColors.peachBtnColor,
                                  onPressed: () {
                                    Navigator.of(context).pushAndRemoveUntil(
                                      customRoute(const HomePage()),
                                      (Route<dynamic> route) => false,
                                    );
                                  },
                                ),
                              ),
                              SizedBox(width: AppRes.h10(context) * 2.0),
                              Expanded(
                                child: customAppBtn(
                                  btnTxt: 'Yes, Please!',
                                  btnColor: AppColors.yelloBtnColor,
                                  onPressed: () {
                                    if (formKey.currentState?.validate() ??
                                        false) {
                                      userController.updateUserDetails(context,
                                          phone: phoneController.text,
                                          isOtpReceived: isOtpReceived,
                                          navigateAfterUpdate: true);
                                    }
                                  },
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                );
        }),
      ),
    );
  }
}
