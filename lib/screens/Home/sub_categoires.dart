import 'package:BWC/constant/common_imports.dart';

class SubCategoriesPage extends StatefulWidget {
  final dynamic postId;
  final dynamic title;
  const SubCategoriesPage({super.key, required this.postId, required this.title});

  @override
  State<SubCategoriesPage> createState() => _SubCategoriesPageState();
}

class _SubCategoriesPageState extends State<SubCategoriesPage> {
  final Postcontroller postcontroller = Get.put(Postcontroller());

  @override
  void initState() {
    super.initState();
    _refreshSubPosts();
  }

  Future<void> _refreshSubPosts() async {
    // await postcontroller.fetchSubPost(widget.postId);
    await postcontroller.fetchSubPostByUserId(widget.postId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar(
          context,
          widget.title.toString(),
          const Icon(
            Icons.arrow_back_ios,
            color: AppColors.arrowBackColor,
          ),
        ),
        body: Obx(() {
          if (postcontroller.isLoading.value) {
            return Center(child: customLoaderShimmer());
          }

          // Sort subPosts by createdAt in ascending order (oldest first)
          // List<Map<String, dynamic>> sortedSubPosts = List.from(postcontroller.subPosts)..sort((a, b) => DateTime.parse(a['createdAt']).compareTo(DateTime.parse(b['createdAt'])));
          List<Map<String, dynamic>> sortedSubPosts = postcontroller.subPosts;
          return Padding(
            padding: EdgeInsets.only(
              left: AppRes.h10(context) * 2.0,
              right: AppRes.h10(context) * 2.0,
            ),
            child: RefreshIndicator(
              onRefresh: _refreshSubPosts,
              child: sortedSubPosts.isEmpty
                  ? dataNotFound(context)
                  : ListView.builder(
                      itemCount: sortedSubPosts.length,
                      itemBuilder: (context, index) {
                        final subPost = sortedSubPosts[index];
                        final image = subPost['image'] ?? AppAssets.imageNotFound;
                        final title = subPost['postName'] ?? '';
                        // print("subPost: ${subPost['createdAt']}");

                        return Padding(
                          padding: EdgeInsets.only(bottom: AppRes.h10(context) * 2.0),
                          child: InkWell(
                            onTap: () {
                              final subPostDetails = subPost['subPostDetails'];

                              if (subPostDetails != null && subPostDetails.isNotEmpty) {
                                Navigator.of(context).push(
                                  customRoute(
                                    DetailsPage(
                                      currentIndex: index,
                                      subPosts: sortedSubPosts,
                                    ),
                                  ),
                                );
                              } else {
                                Navigator.of(context)
                                    .push(
                                  customRoute(
                                    SubCategoriesPage(
                                      postId: subPost['id'],
                                      title: subPost['postName'] ?? 'No Title',
                                    ),
                                  ),
                                )
                                    .then((_) {
                                  _refreshSubPosts();
                                });
                              }
                            },
                            child: subContainerWidget(context, image, title),
                          ),
                        );
                      },
                    ),
            ),
          );
        }));
  }
}
