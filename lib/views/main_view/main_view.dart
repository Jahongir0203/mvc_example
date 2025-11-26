import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

@RoutePage(name: "MainViewRoute")
class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("main")));
  }
}
