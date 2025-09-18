import 'package:BWC/constant/common_imports.dart';

Widget customAppBtn({
  required String btnTxt,
  required Color btnColor,
  IconData? iconLeft,
  IconData? iconRight,
  VoidCallback? onPressed,
  Color? titleColor,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: btnColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 12),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (iconLeft != null)
          Icon(
            iconLeft,
            color: AppColors.blackTxtColor,
            size: 15,
          ),
        Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Text(
            btnTxt,
            style: TextStyle(
              fontSize: 14,
              color: titleColor ?? AppColors.blackTxtColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        if (iconRight != null)
          Icon(
            iconRight,
            color: AppColors.blackTxtColor,
            size: 15,
          ),
      ],
    ),
  );
}
