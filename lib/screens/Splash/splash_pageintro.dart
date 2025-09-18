import 'package:BWC/constant/common_imports.dart';

class SplashPageIntro extends StatelessWidget {
  const SplashPageIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Image.asset(AppAssets.splashLogo2),
              SizedBox(
                height: AppRes.h10(context) * 3.0,
              ),
              Text(
                welcome,
                style: AppTextStyles.mainHeading,
              ),
              SizedBox(height: AppRes.h10(context) * 2.0),
              Text(welcomeTxt,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.middleHeading),
            ],
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: AppRes.h10(context) * 11.0),
              child: customAppBtn(
                  btnTxt: nxtBtn,
                  btnColor: AppColors.yelloBtnColor,
                  onPressed: () {
                    Navigator.of(context).push(customRoute(const Loginpage()));
                  }),
            ),
          ),
        ],
      ),
    );
  }
}
