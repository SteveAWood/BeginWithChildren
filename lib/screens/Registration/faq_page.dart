import 'package:BWC/constant/common_imports.dart';

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  final UserDetailsController userController = Get.put(UserDetailsController());

  @override
  void initState() {
    super.initState();
    userController.fetchEntrollmentFAQ();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                left: AppRes.h10(context) * 3.0,
                right: AppRes.h10(context) * 3.0,
                top: AppRes.h10(context) * 2.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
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
                          Text(
                            'Enrollment FAQ',
                            style: AppTextStyles.f24W6Cb,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppRes.h10(context) * 5.0),
                Obx(() {
                  final item = userController.enrollmentFaq;

                  return userController.isLoading.value
                      ? SizedBox(height: 600, child: customLoaderFAQShimmer())
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HtmlWidget(
                              item['content'] ?? " ",
                            ),
                          ],
                        );
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
