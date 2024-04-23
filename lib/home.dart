import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:winpark/screens/current_bookings.dart';
import 'package:winpark/screens/myprofile_screen.dart';
import 'package:winpark/screens/notificationpage.dart';
import 'package:winpark/screens/parkingspaces.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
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
            tabs: [
              const Tab(icon: Icon(Icons.home)),
              Tab(
                icon: Builder(
                  builder: (context) {
                    final TabController tabController =
                        DefaultTabController.of(context);
                    final bool isSelected = tabController.index == 1;
                    return SvgPicture.asset(
                      'assets/images/icon_booking_new.svg',
                      width: 24,
                      height: 24,
                      color: isSelected ? Colors.green : Colors.black,
                      colorBlendMode: BlendMode.modulate,
                    );
                  },
                ),
              ),
              const Tab(icon: Icon(Icons.notification_add_rounded)),
              const Tab(
                icon: Icon(Icons.person),
              )
            ],
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorPadding: const EdgeInsets.symmetric(horizontal: 16.0),
            unselectedLabelColor: Colors.black,
            labelColor: Colors.green,
          ),
        ),
      ),
    );
  }
}
