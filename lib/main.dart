import 'package:firebase_core/firebase_core.dart';
import 'package:firrebase_car/Auth/ui/loginScreen.dart';
import 'package:firrebase_car/Auth/ui/signupScreen.dart';
import 'package:firrebase_car/firebase_options.dart';
import 'package:firrebase_car/pages/home.dart';
import 'package:firrebase_car/service/authservice.dart';
import 'package:firrebase_car/service/notificattion.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await NotificationService.instance.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      //home: const Loginscreen(),
      routes: {
        "/": (context) => CheckUserLogin(),
        "/login": (context) => Loginscreen(),
        "/home": (context) => Home(),
        "/signup": (context) => Signupscreen(),
      },
    );
  }
}

class CheckUserLogin extends StatefulWidget {
  const CheckUserLogin({super.key});

  @override
  State<CheckUserLogin> createState() => _CheckUserLoginState();
}

class _CheckUserLoginState extends State<CheckUserLogin> {
  @override
  void initState() {
    AuthserviceHelper.isUserLoggedIn().then((value) {
      if (value) {
        Navigator.pushReplacementNamed(context, "/home");
      } else {
        Navigator.pushReplacementNamed(context, "/home");
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
