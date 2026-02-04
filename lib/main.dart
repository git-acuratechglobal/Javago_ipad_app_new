import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:java_go/Theme/theme.dart';
import 'package:java_go/service/firebase_service.dart';
import 'package:java_go/service/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth/pages/login/login_screen.dart';
import 'home/bottombar.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await dotenv.load(fileName: "assets/.env");
  // final spTest = dotenv.env['STRIPE_PUBLISH_KEY_TEST'];
  // Stripe.publishableKey = spTest!;
  // await Stripe.instance.applySettings();
  await Firebase.initializeApp();
  await FirebaseMessageService().initialize();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: JavaGoApp(),
    ),
  );
}

class JavaGoApp extends ConsumerStatefulWidget {
  const JavaGoApp({super.key});

  @override
  ConsumerState createState() => _JavaGoAppState();
}

class _JavaGoAppState extends ConsumerState<JavaGoApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleFcmToken();
    });
  }

  Future<void> _handleFcmToken() async {
    final localStorage = ref.read(localStorageServiceProvider);
    final firebaseService = ref.read(firebaseServiceProvider);

    final savedToken = localStorage.getFcmToken();
    if (savedToken != null) return;

    final newToken = await firebaseService.getFcmToken();
    if (newToken != null) {
      localStorage.setFcmToken(newToken);
      ref.invalidate(localStorageServiceProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = ref.watch(localStorageServiceProvider).getUserLoginSaved();
    final isLandscape = MediaQueryData.fromWindow(WidgetsBinding.instance.window).orientation ==
        Orientation.landscape;
    final baseSize = isLandscape ? const Size(1194, 834) : const Size(834, 1194);
    return OrientationBuilder(builder: (context, orientation) {
      final baseSize =
          orientation == Orientation.landscape ? const Size(1194, 834) : const Size(834, 1194);

      return ScreenUtilInit(
          // designSize: Size(1194, 834),
          designSize: baseSize,
          builder: (context, child) {
            return MaterialApp(
              navigatorKey: navigatorKey,
              title: 'JAVA GO',
              theme: Themes.lightTheme,
              home: isLoggedIn ? CustomBottomNavBar() : const LoginScreen(),
              debugShowCheckedModeBanner: false,
            );
          });
    });
  }
}
