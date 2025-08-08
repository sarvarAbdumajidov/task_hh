import 'package:flutter/material.dart';
import 'package:tab_bar/tab_view_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: TabViewPage());
  }
}
