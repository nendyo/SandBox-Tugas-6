import 'package:kasirku/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kasirku/themes.dart';
import 'package:provider/provider.dart';

import 'pages/login.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppThemes.light,
        home: LoginPage(),
      ),
    );
  }
}
