import 'package:ecomm_395/domain/constant/app_routes.dart';
import 'package:flutter/material.dart';

import 'cart_page.dart';
import 'home_page.dart';

class DashBoardPage extends StatefulWidget {
  const DashBoardPage({super.key});

  @override
  State<DashBoardPage> createState() => _DashBoardPageState();
}

class _DashBoardPageState extends State<DashBoardPage> {
  int selectedIndex = 0;
  List<Widget> navWidgets = [
    HomePage(),
  Scaffold(),
    Scaffold(),
  HomePage(),
    Scaffold(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBody: true,
      body:navWidgets[selectedIndex] ,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: const Icon(Icons.home),
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 5,
        shape: CircularNotchedRectangle(),
        elevation: 21,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {
                selectedIndex = 0;
                setState(() {});
              },
              icon: Icon(
                selectedIndex == 0
                    ? Icons.dashboard_customize
                    : Icons.dashboard_customize_outlined,
                color: selectedIndex == 0 ? Colors.orange : Colors.grey,
              ),
            ),
            IconButton(
              onPressed: () {
                selectedIndex = 1;
                setState(() {});
              },
              icon: selectedIndex==1?Icon(Icons.favorite,color: Colors.orange):Icon(
                Icons.favorite_border,
                color: selectedIndex == 1 ? Colors.orange : Colors.grey,
              ),
            ),
            SizedBox(width: 50),
            IconButton(
              onPressed: () {
               Navigator.pushNamed(context, AppRoutes.CartScreen);
              },
              icon: selectedIndex==3?Icon(Icons.shopping_cart,color: Colors.orange):Icon(
                Icons.shopping_cart_outlined,
                color: selectedIndex == 3 ? Colors.orange : Colors.grey,
              ),
            ),
            IconButton(
              onPressed: () {
                selectedIndex = 4;
                setState(() {});
              },
              icon: selectedIndex==4?Icon(Icons.account_circle,color: Colors.orange):Icon(
                Icons.account_circle_outlined,
                color: selectedIndex == 4 ? Colors.orange : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
  }
