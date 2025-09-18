import 'package:BWC/constant/common_imports.dart';

Widget accountCard(BuildContext context, String titleTxt, String? descTxt,
    {bool showDivider = false, Color? titleColor, VoidCallback? onTap}) {
  return Column(
    children: [
      InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppRes.h10(context) * 1.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: AppRes.h10(context) * 16.0,
                child: Text(
                  titleTxt,
                  style: TextStyle(
                    color: titleColor ?? AppColors.arrowBackColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  descTxt ?? "",
                  style: const TextStyle(
                    color: AppColors.blackTxtColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  softWrap: true,
                ),
              ),
              if (descTxt == null || descTxt.isEmpty)
                const Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.txtFieldBorderColor,
                  size: 15,
                ),
            ],
          ),
        ),
      ),
      if (showDivider) Divider(color: Colors.grey.withOpacity(0.5)),
    ],
  );
}
