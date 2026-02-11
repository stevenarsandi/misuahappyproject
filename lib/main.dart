import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MisuaHappyPOS());
}

class MisuaHappyPOS extends StatelessWidget {
  const MisuaHappyPOS({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Misua Happy',
      theme: ThemeData(useMaterial3: true),
      home: LoginPage(),
    );
  }
  
}