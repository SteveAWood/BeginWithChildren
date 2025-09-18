import 'package:BWC/constant/common_imports.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Postcontroller postcontroller = Get.put(Postcontroller());

  @override
  void initState() {
    super.initState();
    _refreshPosts();
  }

  Future<void> _refreshPosts() async {
    // await postcontroller.fetchMainPost();
    await postcontroller.fetchMainPostByUserId();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
        'Begin with the Children',
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.asset(
            AppAssets.bwcLogo,
            height: 10,
          ),
        ),
        () {
          Navigator.of(context).push(customRoute(const AccountSettingsPage()));
        },
      ),
      body: Obx(() {
        if (postcontroller.isLoading.value) {
          return Center(child: customLoaderShimmer());
        }
        // Sort posts by createdAt in descending order (latest first)
        // List<Map<String, dynamic>> sortedPosts = List.from(postcontroller.mainPosts)..sort((a, b) => DateTime.parse(a['createdAt']).compareTo(DateTime.parse(b['createdAt'])));
        List<Map<String, dynamic>> sortedPosts = postcontroller.mainPosts;
        return RefreshIndicator(
          onRefresh: _refreshPosts,
          child: sortedPosts.isEmpty
              ? dataNotFound(context)
              : ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppRes.h10(context) * 2.0,
                  ),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: sortedPosts.length,
                  itemBuilder: (context, index) {
                    final post = sortedPosts[index];
                    // print('post=> ${post['createdAt']}');

                    return Padding(
                      padding: EdgeInsets.only(bottom: AppRes.h10(context) * 2.0),
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(customRoute(SubCategoriesPage(
                            postId: post['id'] ?? " ",
                            title: post['postName'] ?? " ",
                          )));
                        },
                        child: mainContainerWidget(
                          context,
                          post['image'] ?? '',
                          post['postName'] ?? 'No Title',
                          post['postDescription'] ?? 'No Description',
                        ),
                      ),
                    );
                  },
                ),
        );
      }),
    );
  }
}
