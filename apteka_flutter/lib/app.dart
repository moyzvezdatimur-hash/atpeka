import 'package:flutter/material.dart';
import 'screens/shop_screen.dart';
import 'state/shop_state.dart';

class PharmacyApp extends StatefulWidget {
  const PharmacyApp({super.key});

  @override
  State<PharmacyApp> createState() => _PharmacyAppState();
}

class _PharmacyAppState extends State<PharmacyApp> {
  final ShopState shopState = ShopState();

  @override
  void dispose() {
    shopState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ShopStateScope(
      state: shopState,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Аптека рядом',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF16A6A0),
            primary: const Color(0xFF16A6A0),
          ),
          scaffoldBackgroundColor: const Color(0xFFF7F8FA),
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Color(0xFF20252B),
            elevation: 0,
            centerTitle: false,
          ),
        ),
        home: const ShopScreen(),
      ),
    );
  }
}
