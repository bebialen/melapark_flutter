import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';

import 'package:winpark/screens/current_bookings.dart';
import 'package:winpark/screens/myprofile_screen.dart';
import 'package:winpark/screens/notificationpage.dart';
import 'package:winpark/screens/parkingspaces.dart';

import 'core/constants/text_constants.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}


class _HomeState extends State<Home> with TickerProviderStateMixin {
  // Define the TabController
  late int _currentIndex;
  late final TabController _tabController = TabController(
    length: 4,
    vsync: this,
    initialIndex: 0,
  );


  @override
  void initState() {
    super.initState();
    // Add a listener to the TabController to call setState() when the selected tab changes
    _tabController.addListener(() => setState(() {}));
    _currentIndex = 0;
  }

  // Helper function to create a tab
  Widget createTab(BuildContext context, String imagePath, String label, int index) {
    final bool isSelected = _tabController.index == index;

    return Container(
      // The container takes up the full space of the tab
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        // Rounded corners
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Display the icon with color depending on the tab selection
          Image.asset(
            imagePath,
            width: 22,
            height: 22,
            color: isSelected ? Colors.green : Colors.black87,
          ),
          // Display the label only if the tab is selected
          if (isSelected) Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              label,
              style: TextStyle(color: Colors.green,fontSize: 12.0),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 10),
        switchInCurve: Curves.linear,
        switchOutCurve: Curves.linear,
        child: IndexedStack(
          index: _currentIndex,
          key: ValueKey<int>(_currentIndex),
          children: const [
            Parkingspaces(),
            DailyBookings(),
            NotificationPage(),
            ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: TabBar(
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        controller: _tabController,
        tabs: [
          Tab(
            child: createTab(
              context,
              'assets/images/home_icon_new.png',
              home,
              0,
            ),
          ),
          Tab(
            child: createTab(
              context,
              'assets/images/logo_offcl.png',
              booking,
              1,
            ),
          ),
          Tab(
            child: createTab(
              context,
              'assets/images/notification_icon_new.png',
              notifications,
              2,
            ),
          ),
          Tab(
            child: createTab(context,
                'assets/images/user_icon_new.png',
                profile,
                3),
          )
        ],
        unselectedLabelColor: Colors.transparent,
        labelColor: Colors.green,
        indicator: BoxDecoration(),
      ),
    );
  }

  @override
  void dispose() {
    // Dispose of the TabController when the widget is disposed
    _tabController.dispose();
    super.dispose();
  }

}
