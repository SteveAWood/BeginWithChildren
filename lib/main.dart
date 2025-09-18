import 'package:BWC/constant/common_imports.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  //******************FIREBASE************************* */
  // Initialize notifications before Firebase
  NotificationService notificationService = NotificationService();
  await notificationService.initializeAwesomeNotifications();

  // Initialize Firebase and Notifications
  FirebaseService firebaseService = FirebaseService();
  await firebaseService.initializeFirebase();

  //******************Restricts Portrait Mode ************************* */
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'BWC',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            home: const Splashpage(),
          );
        });
  }
}
