import 'package:BWC/constant/common_imports.dart';

customAppBar(BuildContext context, String titleTxt, Widget customIcon,
    [Function()? onClickFunction]) {
  return AppBar(
    scrolledUnderElevation: 0,
    forceMaterialTransparency: true,
    elevation: 0,
    leading: InkWell(
      onTap: () {
        if (onClickFunction != null) {
          onClickFunction();
        } else {
          Navigator.pop(context);
        }
      },
      child: customIcon,
    ),
    centerTitle: true,
    title: Text(
      titleTxt,
      style: const TextStyle(
        color: AppColors.blackTxtColor,
        fontWeight: FontWeight.w600,
        fontSize: 20,
      ),
    ),
  );
}
