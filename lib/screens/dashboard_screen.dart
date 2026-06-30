import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_frontend/models/mac_toolbar.dart';
import 'package:flutter_frontend/models/user_model.dart';
import 'package:flutter_frontend/services/login_screen.dart';
import 'package:flutter_frontend/widgets/dashboard_content.dart';
import 'package:flutter_frontend/widgets/dashboard_header.dart';
import 'package:flutter_frontend/widgets/menu_data.dart';
import 'package:flutter_frontend/widgets/side_icon_bar.dart';
import 'package:flutter_frontend/widgets/side_menu.dart';
import 'package:flutter_frontend/widgets/side_sub_menu.dart';
import '../utils/responsive.dart';

class DashboardScreen extends StatefulWidget {
  final UserModel user;
  const DashboardScreen({super.key, required this.user});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;
  int selectedMainMenu = 0;
  int selectedSubMenu = 0;

  static const platform = MethodChannel('app/login');

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      MacToolbar.updateTitle(getPageTitle());
    });

    // Listen for logout from macOS toolbar
    platform.setMethodCallHandler((call) async {
      if (call.method == 'logout') {
        if (!mounted) return;

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    });
  }

  void changeMainMenu(int index) {
    setState(() {
      selectedMainMenu = index;

      if (menus[index].children.isNotEmpty) {
        selectedSubMenu = menus[index].children.first.pageIndex;
      } else {
        selectedSubMenu = 0;
      }
    });
  }

  void changeSubMenu(int page) {
    setState(() {
      selectedSubMenu = page;
    });
  }

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });

    MacToolbar.updateTitle(getPageTitle());

    if (Responsive.isMobile(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Responsive.isMobile(context)
          ? Drawer(
              child: SideMenu(
                selectedIndex: selectedIndex,
                onItemSelected: changePage,
              ),
            )
          : null,
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFFFFFF), // 👈 background color
        ),

        child: Row(
          children: [
            SideIconBar(
              selectedMainMenu: selectedMainMenu,
              onSelected: changeMainMenu,
            ),

            SideSubMenu(
              selectedMainMenu: selectedMainMenu,
              selectedSubMenu: selectedSubMenu,
              onSubSelected: changeSubMenu,
            ),

            Expanded(child: DashboardContent(selectedIndex: selectedSubMenu)),
          ],
        ),
        // child: Row(
        //   children: [
        //     if (!Responsive.isMobile(context))
        //       SideMenu(
        //         selectedIndex: selectedIndex,
        //         onItemSelected: changePage,
        //       ),

        //     Expanded(
        //       child: Column(
        //         children: [
        //           DashboardHeader(title: getPageTitle(), user: widget.user),

        //           Expanded(
        //             child: Container(
        //               padding: EdgeInsets.symmetric(horizontal: 21),
        //               decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
        //               child: DashboardContent(selectedIndex: selectedIndex),
        //             ),
        //           ),
        //         ],
        //       ),
        //     ),
        //   ],
        // ),
      ),
    );
  }

  String getPageTitle() {
    switch (selectedIndex) {
      case 0:
        return "Dashboard";

      case 1:
        return "Services";

      case 2:
        return "Users Management";

      case 3:
        return "Users Management";

      case 4:
        return "Settings";

      default:
        return "Dashboard";
    }
  }
}
