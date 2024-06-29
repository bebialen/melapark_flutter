import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:winpark/blocks/location/location_services_bloc.dart';
import 'package:winpark/blocks/location/location_services_event.dart';

import 'package:winpark/screens/current_bookings.dart';
import 'package:winpark/screens/myprofile_screen.dart';
import 'package:winpark/screens/notificationpage.dart';
import 'package:winpark/screens/parkingspaces.dart';

import 'core/constants/Ui_Colors.dart';

class Home extends StatefulWidget {
  final int initialIndex;
  final bool showMap;
  const Home({Key? key, required this.initialIndex, required this.showMap})
      : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  // Define the TabController
  late int _currentIndex;
  late final TabController _tabController = TabController(
    length: 4,
    vsync: this,
    initialIndex: widget.initialIndex,
  );

  @override
  void initState() {
    super.initState();
    // Add a listener to the TabController to call setState() when the selected tab changes
    _tabController.addListener(() => setState(() {}));
    _currentIndex = widget.initialIndex;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Access the DefaultTabController here
    _tabController.index = widget.initialIndex;
    _currentIndex = widget.initialIndex;
  }

  static DateTime? currentBackPressTime;

  static Future<void> handlePop() async {
    DateTime now = DateTime.now().toUtc().toLocal();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(msg: "Press back again to exit");
    } else {
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    print('show map in home--${widget.showMap}');
    return BlocProvider(
      create: (_) => LocationServiceBloc()
        ..add(RequestLocationPermission())
        ..add(EnableLocationService()),
      child: Scaffold(
        body: PopScope(
          canPop: false,
          onPopInvoked: (bool didPop) async {
            print("####################");
            print("########POPINVOKED############");
            if (didPop) return;
            await handlePop();
          },
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 10),
            switchInCurve: Curves.linear,
            switchOutCurve: Curves.linear,
            child: IndexedStack(
              index: _currentIndex,
              key: ValueKey<int>(_currentIndex),
              children: [
                Parkingspaces(showMap: widget.showMap),
                const DailyBookings(),
                const NotificationPage(),
                ProfilePage(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Material(
          elevation: 8.0,
          child: Container(
            height: 60, // Adjust height as desired
            color: Theme.of(context)
                .scaffoldBackgroundColor, // Set a background color for the container
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Home Tab
                Expanded(
                  child: buildTabItem(
                    context,
                    'assets/images/home_icon_new.png',
                    AppLocalizations.of(context)!.home,
                    0,
                    _currentIndex,
                  ),
                ),
                // Booking Tab
                Expanded(
                  child: buildTabItem(
                    context,
                    'assets/images/logo_offcl.png',
                    AppLocalizations.of(context)!.booking,
                    1,
                    _currentIndex,
                  ),
                ),
                // Notifications Tab
                Expanded(
                  child: buildTabItem(
                    context,
                    'assets/images/notification_icon_new.png',
                    AppLocalizations.of(context)!.notifications,
                    2,
                    _currentIndex,
                  ),
                ),
                // Profile Tab
                Expanded(
                  child: buildTabItem(
                    context,
                    'assets/images/user_icon_new.png',
                    AppLocalizations.of(context)!.profile,
                    3,
                    _currentIndex,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTabItem(BuildContext context, String iconPath, String label,
      int index, int currentIndex) {
    final bool isSelected = currentIndex == index;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Add padding around the icon for better spacing
        IconButton(
          padding: EdgeInsets.zero, // Remove padding around the icon
          onPressed: () {
            setState(() {
              _currentIndex = index;
            });
          },
          icon: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 25,
                width: 25,
                child: Image.asset(
                  iconPath,
                  color: isSelected ? booking_green500 : booking_grey500,
                  fit: BoxFit.contain,
                ),
              ),
              if (isSelected) // Show text only if selected
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4), // Adjust top padding as needed
                  child: Text(
                    label,
                    style: TextStyle(
                      color: booking_green500,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    // Dispose of the TabController when the widget is disposed
    _tabController.dispose();
    super.dispose();
  }
}
