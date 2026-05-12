import 'package:ecom_app/components/bottom_nav_bar.dart';
import 'package:ecom_app/pages/cart_page.dart';
import 'package:ecom_app/pages/shop_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // This selected index is to control the bottom nav bar
  int _selectedIndex = 0;

  //this method will update our selected index
  // when the user taps on the bottom bar
  void navigateBottomBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  //pages to display
  final List<Widget> _pages = [
    // Shop Page 
    const ShopPage(),

    //Cart Page
    const CartPage()
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Padding(
                padding: EdgeInsets.only(left: 12.0),
                child: Icon(
                  Icons.menu, 
                  color: Colors.black,
                ),
              ),
              onPressed: (){
                Scaffold.of(context).openDrawer();
              },
            );
          }
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.grey[900],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //logo
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 50, bottom: 50, right: 50),
                  child: DrawerHeader(child: 
                    Image.asset('lib/images/Nike.png',
                    color: Colors.white,
                  )),
                ),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Divider(color: Colors.grey[800],),
                ),
                
                //other pages
                const Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: ListTile(
                    leading: Icon(
                      Icons.home, 
                      color: Colors.white,
                    ),
                    title: Text(
                      'Home', 
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                
                const Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: ListTile(
                    leading: Icon(
                      Icons.info, 
                      color: Colors.white,
                    ),
                    title: Text(
                      'About', 
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            const Padding(
              padding: const EdgeInsets.only(left: 25, bottom: 25),
              child: ListTile(
                leading: Icon(
                  Icons.logout, 
                  color: Colors.white,
                ),
                title: Text(
                  'Logout', 
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

          ],
        ),
      ),
      body: _pages[_selectedIndex],
      
    );
  }
}