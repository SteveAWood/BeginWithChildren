import 'package:BWC/constant/common_imports.dart';
import 'package:country_picker/country_picker.dart';

class Registrationpage extends StatefulWidget {
  const Registrationpage({super.key});

  @override
  State<Registrationpage> createState() => _RegistrationpageState();
}

class _RegistrationpageState extends State<Registrationpage> {
  final AuthController authController = Get.put(AuthController());
  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmEmailController = TextEditingController();
  final childBirthdayController = TextEditingController();
  final volunteerIDController = TextEditingController();
  final hospitalNameController = TextEditingController();
  final zipCodeController = TextEditingController();
  final countryController = TextEditingController();
  String? selectedCountry;

  String? selectedEnrollmentSource;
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
                    SizedBox(height: AppRes.h10(context) * 2.0),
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
                              Text(registerTxt, style: AppTextStyles.f24W6Cb),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text(subRegisterTxt, style: AppTextStyles.subHeading),

                    // Username TextField
                    SizedBox(height: AppRes.h10(context) * 5.0),
                    customTxtFormField(context, usernameController, usernameTxt, validator: validateUsername),

                    // Registration TextField
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    customTxtFormField(context, emailController, emailTxt, validator: validateEmail),

                    // Confirm Email TextField
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    customTxtFormField(
                      context,
                      confirmEmailController,
                      conEmail,
                      validator: (value) => validateEmailMatch(
                        value,
                        emailController.text,
                      ),
                    ),

                    // Password TextField
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    customTxtFormField(context, passwordController, passTxt, isPasswordField: true, obscureText: obscurePassword, togglePasswordVisibility: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    }, validator: validatePassword),

                    // Dropwon
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    dropdownFormField(
                      context: context,
                      label: enrollTxt,
                      value: selectedEnrollmentSource,
                      items: enrollmentSources,
                      onChanged: (value) {
                        setState(() {
                          selectedEnrollmentSource = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return requiredTxt;
                        }
                        return null;
                      },
                    ),

                    // Hospital Name TextField
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    if (selectedEnrollmentSource == 'Hospital')
                      Column(
                        children: [
                          customTxtFormField(context, hospitalNameController, hospitalTxt, validator: requiredFieldValidator),

                          // Volunteer ID TextField
                          SizedBox(height: AppRes.h10(context) * 2.0),
                          customTxtFormField(context, volunteerIDController, volIDTxt, validator: requiredFieldValidator),
                        ],
                      ),

                    // Child's Birthdate
                    SizedBox(height: AppRes.h10(context) * 2.0),
                    customTxtFormField(context, childBirthdayController, birthTxt,
                        readOnly: true,
                        suffixWidget: Container(
                          margin: EdgeInsets.all(
                            AppRes.h10(context) * 0.8,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: AppRes.h10(context) * 2.0,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(width: 1, color: AppColors.txtFieldBorderColor),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(selectTxt, style: AppTextStyles.f12W4CWB),
                            ],
                          ),
                        ),
                        onTap: () async {
                          DateTime now = DateTime.now();
                          DateTime firstSelectableDate =
                          now.subtract(const Duration(days: 8 * 365));
                          DateTime lastSelectableDate =
                          now.add(const Duration(days: 9 * 30));

                          // Use the previously selected date if available
                          DateTime initialDate = now;
                          if (childBirthdayController.text.isNotEmpty) {
                            List<String> dateParts =
                            childBirthdayController.text.split('-');
                            if (dateParts.length == 3) {
                              int month = int.parse(dateParts[0]);
                              int day = int.parse(dateParts[1]);
                              int year = int.parse(dateParts[2]);
                              initialDate = DateTime(year, month, day);
                            }
                          }

                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: initialDate,
                            firstDate: firstSelectableDate,
                            lastDate: lastSelectableDate,
                          );

                          if (pickedDate != null) {
                            setState(() {
                              childBirthdayController.text =
                              "${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}-${pickedDate.year}";
                            });
                          }
                        }, validator: requiredFieldValidator),

                    SizedBox(
                      height: AppRes.h10(context) * 3.0,
                    ),
                    customTxtFormField(context, TextEditingController(text: selectedCountry ?? ""), countryTxt, readOnly: true, suffixWidget: const Icon(Icons.arrow_drop_down), onTap: () {
                      showCountryPicker(
                        context: context,
                        showPhoneCode: false,
                        onSelect: (Country country) {
                          setState(() {
                            selectedCountry = country.name;
                          });
                        },
                      );
                    }, validator: requiredFieldValidator),

                    //Get Location and FAQ
                    SizedBox(
                      height: AppRes.h10(context) * 3.0,
                    ),

                    customTxtFormField(context, zipCodeController, "ZIP Code", isDone: true, isNumberOnly: true, validator: requiredFieldValidator),

                    //Buttons Enroll and FAQ
                    SizedBox(
                      height: AppRes.h10(context) * 3.0,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Obx(() {
                            return authController.isLoading.value
                                ? customLoader()
                                : customAppBtn(
                                    btnTxt: 'Enroll',
                                    btnColor: AppColors.yelloBtnColor,
                                    onPressed: () {
                                      if (formKey.currentState?.validate() ?? false) {
                                        authController.registrationAuth(
                                          context: context,
                                          username: usernameController.text,
                                          email: emailController.text,
                                          password: passwordController.text,
                                          enrollmentSource: selectedEnrollmentSource.toString(),
                                          hospitalName: hospitalNameController.text,
                                          volunteerID: volunteerIDController.text,
                                          dateofBirth: childBirthdayController.text,
                                          zipCode: zipCodeController.text,
                                          country: selectedCountry.toString(),
                                        );
                                      }
                                    });
                          }),
                        ),
                      ],
                    ),

                    SizedBox(height: AppRes.h10(context) * 1.0),
                    Row(
                      children: [
                        Expanded(
                          child: customAppBtn(
                              btnTxt: 'FAQ',
                              btnColor: AppColors.peachBtnColor,
                              onPressed: () {
                                Navigator.of(context).push(customRoute(const FaqPage()));
                              }),
                        ),
                      ],
                    ),

                    SizedBox(height: AppRes.h10(context) * 2.0),

                    //Privacy Policy text
                    RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(children: [
                          TextSpan(
                            text: "$policyTxt1 ",
                            style: AppTextStyles.f12W4CWB,
                          ),
                          TextSpan(
                              text: policyTxt2,
                              style: AppTextStyles.f12W4Cp,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  launchUrl(Uri.parse(AppUri.privacyPolicyUrl));
                                }),
                          TextSpan(
                            text: "and ",
                            style: AppTextStyles.f12W4CWB,
                          ),
                          TextSpan(
                              text: policyTxt3,
                              style: AppTextStyles.f12W4Cp,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  launchUrl(Uri.parse(AppUri.termsConditionUrl));
                                }),
                        ]))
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
