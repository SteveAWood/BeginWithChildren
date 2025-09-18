import 'package:BWC/constant/common_imports.dart';

class DetailsPage extends StatefulWidget {
  final int currentIndex;
  final List<Map<String, dynamic>> subPosts;

  const DetailsPage(
      {super.key, required this.currentIndex, required this.subPosts});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late int currentIndex;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.currentIndex;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  void navigateTo(int newIndex) {
    final item = widget.subPosts[newIndex];
    print(item);

    if (item['subPostDetails'] != null && item['subPostDetails'].isNotEmpty) {
      if (newIndex >= 0 && newIndex < widget.subPosts.length) {
        setState(() {
          currentIndex = newIndex;
          _scrollController.animateTo(
            0.0,
            duration: const Duration(milliseconds: 100),
            curve: Curves.easeInOut,
          );
        });
      }
    } else {
      // Navigator.of(context)
      //     .push(
      //   customRoute(
      //     SubCategoriesPage(
      //       postId: item['id'],
      //       title: item['postName'] ?? 'No Title',
      //     ),
      //   ),
      // )
      //     .then((_) {
      //   //_refreshSubPosts();
      // });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.subPosts[currentIndex];
    final subPostDetail =
    (item['subPostDetails'] != null && item['subPostDetails'].isNotEmpty)
        ? item['subPostDetails'][0]
        : null;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _scrollController.animateTo(
            0.0,
            duration: const Duration(milliseconds: 10),
            curve: Curves.easeInOut,
          );
        },
        backgroundColor: Colors.grey,
        shape: const CircleBorder(),
        elevation: 0,
        mini: true,
        child: const Icon(
          Icons.keyboard_arrow_up_outlined,
          color: Colors.white,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(AppRes.h10(context) * 1.0),
                    decoration: BoxDecoration(
                      gradient: AppColors().myGradient,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: ClipOval(
                                child: Container(
                                  width: AppRes.h10(context) * 3.5,
                                  height: AppRes.h10(context) * 3.5,
                                  color: Colors.white60,
                                  child: const Icon(
                                    Icons.arrow_back_ios_new,
                                    color: AppColors.arrowBackColor,
                                    size: 15,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                item['postName'].toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.blackTxtColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (item['image'] != null)
                    CachedNetworkImage(
                      imageUrl: item['image']!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => loadingIndicator(context),
                      errorWidget: (context, url, error) =>
                      const Icon(Icons.error),
                    ),
                  SizedBox(height: AppRes.h10(context) * 2.0),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: AppRes.h10(context) * 2.0,
                    right: AppRes.h10(context) * 2.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    subPostDetail['isDisable'] == false
                        ? HtmlWidget(
                      onLoadingBuilder:
                          (context, element, loadingProgress) {
                        return SizedBox(
                            height: AppRes.h10(context) * 50.0,
                            child: customLoaderDeatilsShimmer());
                      },
                      subPostDetail['content']!,
                    )
                        : Center(
                      child: Text(
                        "\" No Article Available \"",
                        style: AppTextStyles.f16W5Cb.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppRes.h10(context) * 3.0,
                  vertical: AppRes.h10(context) * 2.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    customAppBtn(
                      btnTxt: 'Back',
                      titleColor: currentIndex > 0
                          ? AppColors.blackTxtColor
                          : Colors.grey,
                      btnColor: currentIndex > 0
                          ? AppColors.whitBtnColor
                          : const Color.fromARGB(133, 220, 207, 207),
                      iconLeft: Icons.arrow_back_ios,
                      onPressed: () {
                        if (currentIndex > 0) {
                          navigateTo(currentIndex - 1);
                        } else {}
                      },
                    ),
                    const SizedBox(width: 10),
                    customAppBtn(
                      btnTxt: 'Next',
                      titleColor: currentIndex < widget.subPosts.length - 1
                          ? AppColors.blackTxtColor
                          : Colors.grey,
                      btnColor: currentIndex < widget.subPosts.length - 1
                          ? AppColors.yelloBtnColor
                          : const Color.fromARGB(133, 220, 207, 207),
                      iconRight: Icons.arrow_forward_ios,
                      onPressed: () {
                        if (currentIndex < widget.subPosts.length - 1) {
                          navigateTo(currentIndex + 1);
                        } else {}
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}