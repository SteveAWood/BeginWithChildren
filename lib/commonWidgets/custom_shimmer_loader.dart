import 'package:BWC/constant/common_imports.dart';

Widget customLoaderShimmer() {
  return ListView.builder(
    itemCount: 1,
    itemBuilder: (context, index) {
      return Padding(
        padding: EdgeInsets.all(AppRes.h10(context) * 1.5),
        child: Column(
          children: [
            shimmerContainer(context, 100.0, 1.5),
            shimmerContainer(context, 250.0, 1.5),
            shimmerContainer(context, 150.0, 1.5),
            shimmerContainer(context, 100.0, 1.5),
          ],
        ),
      );
    },
  );
}

Widget customLoaderDeatilsShimmer() {
  return ListView.builder(
    itemCount: 1,
    itemBuilder: (context, index) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // shimmerContainer(context, 10.0, 0.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 100, child: shimmerContainer(context, 10.0, 0.5)),
              SizedBox(width: 100, child: shimmerContainer(context, 10.0, 0.5)),
            ],
          ),
          shimmerContainer(context, 10.0, 0.5),
          shimmerContainer(context, 10.0, 0.5),
          SizedBox(width: 250, child: shimmerContainer(context, 10.0, 0.5)),

          shimmerContainer(context, 250.0, 0.5),
          shimmerContainer(context, 10.0, 0.5),
          shimmerContainer(context, 10.0, 0.5),
        ],
      );
    },
  );
}

Widget customLoaderFAQShimmer() {
  return ListView.builder(
    itemCount: 5,
    itemBuilder: (context, index) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
                width: 200, child: shimmerContainer(context, 10.0, 0.5)),
          ),
          shimmerContainer(context, 10.0, 0.5),
          shimmerContainer(context, 10.0, 0.5),
          shimmerContainer(context, 10.0, 0.5),
          shimmerContainer(context, 10.0, 0.5),
        ],
      );
    },
  );
}

Widget shimmerContainer(context, containerHeight, paddingHeight) {
  return Padding(
    padding: EdgeInsets.all(AppRes.h10(context) * paddingHeight),
    child: Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: containerHeight,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(10)),
      ),
    ),
  );
}
