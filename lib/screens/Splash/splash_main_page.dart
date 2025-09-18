import 'package:BWC/constant/common_imports.dart';
import 'package:http/http.dart';

class Splashpage extends StatefulWidget {
  const Splashpage({super.key});

  @override
  State<Splashpage> createState() => _SplashpageState();
}

class _SplashpageState extends State<Splashpage> {
  bool _showButtons = false;
  Client? httpClient;
  String? finalToken;
  bool? checkView;
  NetworkController networkController = Get.put(NetworkController());

  @override
  void initState() {
    super.initState();
    // Listen to the changes in the network connection state
    ever(networkController.isConnected, (_) {
      if (networkController.isConnected.value) {
        // Once the internet is connected, run getValidationData
        loadDate();
      } else {
        // Show no connection dialog if not connected
        showNoConnectionDialog();
      }
    });

    // If there's no connection initially, show dialog, else proceed with validation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Check the initial network status
      if (networkController.isConnected.value == false) {
        showNoConnectionDialog();
      } else {
        loadDate();
      }
    });
  }

  Future<Timer> loadDate() async {
    return Timer(const Duration(seconds: 2), isLoggedIn);
  }

  Future<void> isLoggedIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var savedToken = prefs.getString("accessToken");
    print('The saved accessToken is: $savedToken');

    if (savedToken != null && savedToken.isNotEmpty) {
      Navigator.of(context).pushReplacement(customRoute(const IntorPage()));
    } else {
      print('else');
      setState(() {
        _showButtons = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    print(_showButtons);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.splashBg),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppAssets.splashLogo),
              ],
            ),
          ),
          if (_showButtons)
            Positioned(
              bottom: AppRes.h10(context) * 3.0,
              left: 0,
              right: 0,
              child: Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: AppRes.h10(context) * 2.0),
                child: Row(
                  children: [
                    Expanded(
                      child: customAppBtn(
                          btnTxt: startTxt,
                          btnColor: AppColors.yelloBtnColor,
                          onPressed: () {
                            Navigator.of(context)
                                .push(customRoute(const SplashPageIntro()));
                          }),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: customAppBtn(
                          btnTxt: loginTxt,
                          btnColor: AppColors.whitBtnColor,
                          onPressed: () {
                            Navigator.of(context)
                                .push(customRoute(const Loginpage()));
                          }),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
