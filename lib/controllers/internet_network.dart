import 'package:BWC/constant/common_imports.dart';

class NetworkController extends GetxController {
  final Connectivity connectivity = Connectivity();
  RxBool isConnected = false.obs;

  @override
  void onInit() {
    super.onInit();
    connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  // Function to check the initial connection status
  Future<void> checkInitialConnection() async {
    final result = await connectivity.checkConnectivity();
    isConnected.value = result != ConnectivityResult.none;
    if (isConnected.value) {
      print("---------- INTERNET CONNECTION FOUND ----------------->");
    } else {
      showNoConnectionDialog();
    }
  }

  // Handle a list of connectivity results
  void _updateConnectionStatus(List<ConnectivityResult> connectivityResult) {
    if (connectivityResult.isEmpty) {
      print('Error: No connectivity results received.');
      isConnected.value = false;
      showNoConnectionDialog();
      return;
    }

    final currentResult = connectivityResult.first;

    print('Connectivity changed: $currentResult');
    if (currentResult == ConnectivityResult.none) {
      print("---------- NO INTERNET CONNECTION ----------------->");
      isConnected.value = false;
      print("the value is : ${isConnected.value}");

      showNoConnectionDialog();
    } else {
      print("---------- INTERNET CONNECTION RESTORED ----------------->");
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      dismissDialogAfterBuild();
      isConnected.value = true;
    }
  }
}

void dismissDialogAfterBuild() {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  });
}

void showNoConnectionDialog() {
  if (!Get.isDialogOpen!) {
    Get.dialog(
      PopScope(
        canPop: false,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 10,
          title: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.wifi_off_rounded,
                size: 40,
                color: AppColors.yelloBtnColor,
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                noInternetTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.f14W4Cb,
              ),
              const SizedBox(
                height: 5,
              ),
              Text(noInternetSubTitle,
                  textAlign: TextAlign.center, style: AppTextStyles.f12W4CWB),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
}
