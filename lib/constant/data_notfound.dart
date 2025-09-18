import 'package:BWC/constant/common_imports.dart';

dataNotFound(context) {
  return SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    child: SizedBox(
      height: MediaQuery.of(context).size.height * 0.8,
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            AppAssets.dataNotFound,
            height: 80,
          ),
          Text(
            "No Data Available",
            style: AppTextStyles.f20W5Cg,
          ),
        ],
      )),
    ),
  );
}
