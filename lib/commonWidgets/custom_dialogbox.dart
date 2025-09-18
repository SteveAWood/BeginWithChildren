import 'package:BWC/constant/common_imports.dart';

enum ButtonLayout {
  single,
  column,
  row,
  none,
}

Future<void> customSheetOrDialog({
  required BuildContext context,
  required String title,
  String? subTitle,
  bool? isSubTitle,
  String? contentTitle,
  Widget? contentWidget,
  Color? fstBtnColors,
  Color? secBtnColors,
  String? fstBtnTxt,
  String? secBtnTxt,
  VoidCallback? onFstPress,
  VoidCallback? onSecPress,
  ButtonLayout layout = ButtonLayout.single,
  bool isBottomSheet = false,
}) {
  if (isBottomSheet) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.blackTxtColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return _buildDialogContent(
              context: context,
              title: title,
              contentTitle: contentTitle,
              isSubTitle: isSubTitle,
              contentWidget: contentWidget,
              layout: layout,
              fstBtnTxt: fstBtnTxt,
              fstBtnColors: fstBtnColors,
              onFstPress: onFstPress,
              secBtnTxt: secBtnTxt,
              secBtnColors: secBtnColors,
              onSecPress: onSecPress,
              setState: setState,
            );
          }),
        ),
      ),
    );
  } else {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return AlertDialog(
              backgroundColor: AppColors.blackTxtColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              contentPadding: EdgeInsets.zero,
              content: _buildDialogContent(
                context: context,
                title: title,
                subTitle: subTitle,
                isSubTitle: isSubTitle,
                contentTitle: contentTitle,
                contentWidget: contentWidget,
                layout: layout,
                fstBtnTxt: fstBtnTxt,
                fstBtnColors: fstBtnColors,
                onFstPress: onFstPress,
                secBtnTxt: secBtnTxt,
                secBtnColors: secBtnColors,
                onSecPress: onSecPress,
                setState: setState,
              ),
            );
          },
        );
      },
    );
  }
}

Widget _buildDialogContent({
  required BuildContext context,
  required String title,
  bool? isSubTitle,
  String? subTitle,
  String? contentTitle,
  Widget? contentWidget,
  ButtonLayout layout = ButtonLayout.single,
  String? fstBtnTxt,
  Color? fstBtnColors,
  VoidCallback? onFstPress,
  String? secBtnTxt,
  Color? secBtnColors,
  VoidCallback? onSecPress,
  StateSetter? setState,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      // Title and Close Button
      Padding(
        padding: EdgeInsets.all(AppRes.h10(context) * 1.6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: title,
                  style: AppTextStyles.appBarTitleStyle,
                  children: isSubTitle == true && subTitle != null
                      ? [
                          TextSpan(
                            text: '\n$subTitle',
                            style: AppTextStyles.subHeading,
                          ),
                        ]
                      : [],
                ),
              ),
            ),
            InkWell(
              onTap: () => Navigator.of(context).pop(),
              child: const Icon(
                Icons.close,
                color: AppColors.whitBtnColor,
                size: 18,
              ),
            ),
          ],
        ),
      ),

      // Content Widget or Title
      Padding(
        padding: EdgeInsets.symmetric(horizontal: AppRes.h10(context) * 1.6),
        child: contentWidget ??
            Text(
              contentTitle ?? '',
              textAlign: TextAlign.center,
              style: AppTextStyles.subHeading,
            ),
      ),
      const SizedBox(height: 20),
      // Buttons
      Padding(
        padding: EdgeInsets.symmetric(
            horizontal: AppRes.h10(context) * 1.6,
            vertical: AppRes.h10(context) * 1.0),
        child: _buildButtons(
          layout: layout,
          fstBtnTxt: fstBtnTxt,
          fstBtnColors: fstBtnColors,
          onFstPress: onFstPress,
          secBtnTxt: secBtnTxt,
          secBtnColors: secBtnColors,
          onSecPress: onSecPress,
        ),
      ),
    ],
  );
}

// Reusing button building methods
Widget _buildButtons({
  required ButtonLayout layout,
  String? fstBtnTxt,
  Color? fstBtnColors,
  VoidCallback? onFstPress,
  String? secBtnTxt,
  Color? secBtnColors,
  VoidCallback? onSecPress,
}) {
  switch (layout) {
    case ButtonLayout.single:
      return _singleButton(fstBtnTxt, fstBtnColors, onFstPress);
    case ButtonLayout.column:
      return _columnButtons(fstBtnTxt, fstBtnColors, onFstPress, secBtnTxt,
          secBtnColors, onSecPress);
    case ButtonLayout.row:
      return _rowButtons(fstBtnTxt, fstBtnColors, onFstPress, secBtnTxt,
          secBtnColors, onSecPress);
    case ButtonLayout.none:
    default:
      return const SizedBox.shrink();
  }
}

Widget _singleButton(String? text, Color? colors, VoidCallback? onPress) {
  return Row(
    children: [
      Expanded(
        child: customAppBtn(
          btnTxt: text ?? 'OK',
          btnColor: colors ?? AppColors.yelloBtnColor,
          onPressed: onPress ?? () {},
        ),
      ),
    ],
  );
}

Widget _columnButtons(
  String? fstText,
  Color? fstColors,
  VoidCallback? onFstPress,
  String? secText,
  Color? secColors,
  VoidCallback? onSecPress,
) {
  return Column(
    children: [
      customAppBtn(
        btnTxt: fstText ?? 'Accept',
        btnColor: fstColors ?? AppColors.yelloBtnColor,
        onPressed: onFstPress ?? () {},
      ),
      const SizedBox(height: 10),
      customAppBtn(
        btnTxt: secText ?? 'Reject',
        btnColor: secColors ?? AppColors.yelloBtnColor,
        onPressed: onSecPress ?? () {},
      ),
    ],
  );
}

Widget _rowButtons(
  String? fstText,
  Color? fstColors,
  VoidCallback? onFstPress,
  String? secText,
  Color? secColors,
  VoidCallback? onSecPress,
) {
  return Row(
    children: [
      Expanded(
        child: customAppBtn(
          btnTxt: fstText ?? 'Yes',
          btnColor: fstColors ?? AppColors.yelloBtnColor,
          onPressed: onFstPress ?? () {},
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: customAppBtn(
          btnTxt: secText ?? 'No',
          btnColor: secColors ?? AppColors.yelloBtnColor,
          onPressed: onSecPress ?? () {},
        ),
      ),
    ],
  );
}

customDialog(BuildContext context, titleTxt, descText,
    {Widget? actionsWidget}) {
  showDialog(
    context: context,
    builder: (
      BuildContext context,
    ) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Text(
          titleTxt,
          style: const TextStyle(
            color: AppColors.blackTxtColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          descText.toString(),
          style: const TextStyle(
            color: AppColors.arrowBackColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: actionsWidget != null ? [actionsWidget] : [],
      );
    },
  );
}
