import 'package:BWC/constant/common_imports.dart';

Widget subContainerWidget(
  BuildContext context,
  String image,
  String? title,
) {
  return Stack(
    alignment: Alignment.bottomLeft,
    children: [
      Container(
        height: AppRes.h10(context) * 25.0,
        decoration: BoxDecoration(
          color: const Color.fromARGB(51, 104, 104, 104),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => loadingIndicator(context),
                  errorWidget: (context, url, error) =>
                      Image.asset(AppAssets.imageNotFound, fit: BoxFit.cover),
                ),
              ),
            ),
          ],
        ),
      ),
      if (title != null && title.isNotEmpty)
        Padding(
          padding: EdgeInsets.all(AppRes.h10(context) * 1.5),
          child: Container(
            padding: EdgeInsets.only(
              left: AppRes.h10(context) * 1.5,
              right: AppRes.h10(context) * 1.5,
              top: AppRes.h10(context) * 0.5,
              bottom: AppRes.h10(context) * 0.5,
            ),
            decoration: BoxDecoration(
              gradient: AppColors().myGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.blackTxtColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
    ],
  );
}
