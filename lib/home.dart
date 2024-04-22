import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/screens/current_bookings.dart';
import 'package:winpark/screens/notificationpage.dart';
import 'package:winpark/screens/parkingspaces.dart';

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          body: const TabBarView(
            children: [
              Parkingspaces(),
              DailyBookings(),
              NotificationPage(),
            ],
          ),
          bottomNavigationBar: TabBar(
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
            ],
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorPadding: EdgeInsets.symmetric(horizontal: 16.0),
            unselectedLabelColor: Colors.black,
            labelColor: Colors.green,
          ),
        ),
      ),
    );
  }
}
