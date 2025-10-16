import 'package:expanse_tracker/constant/app_colors.dart';
import 'package:expanse_tracker/screens/home_screen/home_screen.dart';
import 'package:expanse_tracker/screens/home_screen/payment_screen.dart';
import 'package:expanse_tracker/screens/home_screen/revenue_screen.dart';
import 'package:expanse_tracker/screens/home_screen/setting_screen.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> screens = [
    HomeScreen(),
    PaymentScreen(),
    RevenueScreen(),
    SettingScreen(),
  ];
  int currentScreenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kWhiteColor,
      body: screens[currentScreenIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentScreenIndex,
        onTap: (index) {
          currentScreenIndex = index;
          setState(() {});
        },
        selectedIconTheme: IconThemeData(
          color: AppColors.kBlackColor,
        ),
        selectedLabelStyle: TextStyle(color: AppColors.kBlackColor),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: "Payments"),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on_outlined),
            label: "Revenue",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
