import 'package:BWC/constant/common_imports.dart';

class AccountSettingsPage extends StatefulWidget {
  const AccountSettingsPage({super.key});

  @override
  State<AccountSettingsPage> createState() => _AccountSettingsPageState();
}

class _AccountSettingsPageState extends State<AccountSettingsPage> {
  final UserDetailsController userController = Get.put(UserDetailsController());
  final AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      userController.fetchUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar(
          context,
          'Account Settings',
          const Icon(
            Icons.arrow_back_ios,
            color: AppColors.arrowBackColor,
          ),
        ),
        body: Obx(() {
          final user = userController.user;

          return
            userController.isLoading.value
              ? customLoaderShimmer()
              :
          SingleChildScrollView(
                  child: Padding(
                      padding: EdgeInsets.only(
                        left: AppRes.h10(context) * 1.0,
                        right: AppRes.h10(context) * 1.0,
                        bottom: AppRes.h10(context) * 2.0,
                        top: AppRes.h10(context) * 2.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Personal Information Section",
                              style: AppTextStyles.f16W5Cb,
                            ),
                          ),
                          Card(
                            elevation: 5,
                            child: Column(
                              children: [
                                Column(
                                  children: [
                                    // "${user['firstName'] ?? ""} ${user['lastName'] ?? ""}",

                                    accountCard(context, "User Name", "${user['username'] ?? ""}", showDivider: true),
                                    accountCard(context, "Email", user['email'] ?? " ", showDivider: true),
                                    accountCard(context, "Address", user['address'] ?? " ", showDivider: true),
                                    accountCard(context, "City", user['city'] ?? " ", showDivider: true),
                                    accountCard(context, "State", user['state'] ?? " ", showDivider: true),
                                    accountCard(context, "Phone", user['phone'] ?? " "),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: AppRes.h10(context) * 2.0,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Account Management Section",
                              style: AppTextStyles.f16W5Cb,
                            ),
                          ),
                          Card(
                            elevation: 5,
                            child: Column(
                              children: [
                                accountCard(
                                  context,
                                  "Edit account",
                                  "",
                                  showDivider: true,
                                  onTap: () {
                                    Navigator.of(context).push(customRoute(const EditAccountPage()));
                                  },
                                ),
                                accountCard(
                                  context,
                                  "Change password",
                                  "",
                                  showDivider: true,
                                  onTap: () {
                                    Navigator.of(context).push(customRoute(const ChangePasswordPage()));
                                  },
                                ),
                                accountCard(
                                  context,
                                  "Delete account",
                                  "",
                                  showDivider: true,
                                  onTap: () {
                                    Navigator.of(context).push(customRoute(const DeleteAccountPage()));
                                  },
                                ),
                                accountCard(
                                  context,
                                  "Log out",
                                  "",
                                  titleColor: Colors.red,
                                  onTap: () {
                                    customDialog(context, 'Log out', 'Do you really want to log out?', actionsWidget: Obx(() {
                                      return authController.isLoading.value
                                          ? customLoader()
                                          : Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: customAppBtn(
                                                      btnTxt: 'Cancel',
                                                      btnColor: AppColors.peachBtnColor,
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      }),
                                                ),
                                                SizedBox(
                                                  width: AppRes.h10(context) * 1.0,
                                                ),
                                                Expanded(
                                                  child: customAppBtn(
                                                    btnTxt: 'Log out',
                                                    btnColor: AppColors.yelloBtnColor,
                                                    onPressed: () async {
                                                      authController.logoutAuth(context);
                                                    },
                                                  ),
                                                ),
                                              ],
                                            );
                                    }));
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: AppRes.h10(context) * 2.0,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Referral Section",
                              style: AppTextStyles.f16W5Cb,
                            ),
                          ),
                          Card(
                            elevation: 5,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: accountCard(
                                    context,
                                    "Refer your friends",
                                    "",
                                    onTap: () {},
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: AppRes.h10(context) * 2.0,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Legal and Policy Section",
                              style: AppTextStyles.f16W5Cb,
                            ),
                          ),
                          Card(
                            elevation: 5,
                            child: Column(
                              children: [
                                accountCard(
                                  context,
                                  "Acknowledgements",
                                  "",
                                  showDivider: true,
                                  onTap: () {},
                                ),
                                accountCard(
                                  context,
                                  "Privacy Policy",
                                  "",
                                  showDivider: true,
                                  onTap: () {
                                    launchUrl(Uri.parse(AppUri.privacyPolicyUrl));
                                  },
                                ),
                                accountCard(
                                  context,
                                  "Terms & Conditions",
                                  "",
                                  onTap: () {
                                    launchUrl(Uri.parse(AppUri.termsConditionUrl));
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      )),
                );
        }));
  }
}
