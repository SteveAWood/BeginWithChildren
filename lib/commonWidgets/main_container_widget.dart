import 'package:BWC/constant/common_imports.dart';

Widget mainContainerWidget(BuildContext context, String? imageUrl,
    String? title, String? description) {
  return Container(
    decoration: BoxDecoration(
      gradient: AppColors().myGradient,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Padding(
      padding: EdgeInsets.only(bottom: AppRes.h10(context) * 1.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14), bottom: Radius.circular(14)),
            child: imageUrl != null && imageUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: double.infinity,
                    height: AppRes.h10(context) * 20.0,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => loadingIndicator(context),
                    errorWidget: (context, url, error) =>
                        placeholderImage(context),
                  )
                : placeholderImage(context),
          ),
          SizedBox(height: AppRes.h10(context) * 1.0),
          if (description != null && description.isNotEmpty)
            Text(description, style: AppTextStyles.f14W4Cb),
          if (title != null && title.isNotEmpty)
            Text(
              title,
              style: AppTextStyles.f20W6Cb,
            ),
        ],
      ),
    ),
  );
}

Widget placeholderImage(BuildContext context) {
  return Container(
    width: double.infinity,
    height: AppRes.h10(context) * 17.0,
    color: Colors.grey[300],
    child: const Icon(
      Icons.image_not_supported,
      size: 50,
      color: Colors.grey,
    ),
  );
}

Widget loadingIndicator(BuildContext context) {
  return Container(
    width: double.infinity,
    height: AppRes.h10(context) * 17.0,
    color: Colors.grey[200],
    child: const Center(
      child: CircularProgressIndicator(),
    ),
  );
}
