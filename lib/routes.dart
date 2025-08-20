import 'package:devfestlineup/screen/home/home.dart';
import 'package:devfestlineup/screen/intro/intro_screen.dart';
import 'package:devfestlineup/screen/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Routes {
  static const String splash = "/";
  static const String intro = "/intro";
  static const String home = "/home";

  // mapeamento das rotas do aplicativo
  static Route<dynamic> generateRoute(RouteSettings RouteSettings) {
    switch (RouteSettings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case intro:
        return MaterialPageRoute(builder: (_) => IntroScreen());

      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text("Rota não encontrada"))),
        );
    }
  }
}
