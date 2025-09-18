import 'package:BWC/constant/common_imports.dart';

Widget customLoader() {
  return const Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Center(
        child: SpinKitThreeBounce(
          color: Color(0xff324259),
          size: 30.0,
        ),
      ),
    ],
  );
}
