// ignore_for_file: library_private_types_in_public_api, avoid_print

import 'package:cryptoandcoapp/New_Modules/Basic_Modules/login.dart';
import 'package:cryptoandcoapp/New_Modules/intro_view/splash.dart';
import 'package:cryptoandcoapp/widgets/theme.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:toastification/toastification.dart';

import 'New_Modules/Basic_Modules/register.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // REMOVED: Insecure HttpOverrides that allowed bad certificates.
  // HttpOverrides.global = MyHttpOverrides(); 
  // await Firebase.initializeApp();

  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Null safety: added ?

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(builder: (p0, p1, p2) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      return MaterialApp(
        title: 'cryptoandcoapp_app',
        theme: ThemeData(
            canvasColor: Colors.transparent,
            fontFamily: 'Manrope'),
        debugShowCheckedModeBanner: false,
        home: const MyHomePage(),
      );
    });
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, this.title}); // Null safety
  final String? title; // Null safety

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with WidgetsBindingObserver {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
      child: Consumer<ThemeModel>(
        builder: (context, model1, _) {
          print(model1.isDark);
          return ToastificationWrapper(
            child: MaterialApp(
            title: "cryptoandcoapp_app",
            theme: MyTheme.themeData(model1.isDark, context),
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
            onGenerateRoute: (RouteSettings settings) {
              var routes = <String, WidgetBuilder>{
                '/': (context) => const SplashScreen(),
                '/login': (context) => const Login(),
                '/register': (context) => const Register(),
              };
              WidgetBuilder? builder = routes[settings.name];
              if (builder != null) {
              return MaterialPageRoute(builder: (ctx) => builder(ctx));
              }
              return MaterialPageRoute(builder: (ctx) => const SplashScreen()); // Fallback
            },
            themeMode: ThemeMode.dark,
            supportedLocales: const [
              Locale('en', ''),
              Locale('tr', ''),
            ],
            localeResolutionCallback:
                (Locale? locale, Iterable<Locale> supportedLocales) {
              if (locale == null) return supportedLocales.first;
              for (Locale supportedLocale in supportedLocales) {
                if (supportedLocale.languageCode == locale.languageCode ||
                    supportedLocale.countryCode == locale.countryCode) {
                  return supportedLocale;
                }
              }
              return supportedLocales.elementAt(0);
            },
          ),
          );
        },
      ),
    );
  }
}

@pragma('vm:entry-point')
Future _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
  print("Handling a background message: ${message.notification.toString()}");
}

// REMOVED: Insecure MyHttpOverrides class
