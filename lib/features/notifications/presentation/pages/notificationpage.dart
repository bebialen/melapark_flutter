import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/features/notifications/presentation/widget/notification.dart';
import '../bloc/notification/remote_notification_bloc.dart';
import '../bloc/notification/remote_notification_state.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppbar(context),
      body: _buildBody(),
    );
  }

  AppBar _buildAppbar(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;
      return AppBar(
        title: Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 19.0),
            child: const Text(
              'Notifications',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        flexibleSpace: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/home_img_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
        toolbarHeight: appBarHeight,
      );
    }

  _buildBody() {
    return BlocBuilder<RemoteNotificationBloc, RemoteNotificationState>(
        builder: (_, state) {
          if (state is RemoteNotificationLoading) {
            return const Center(child: CupertinoActivityIndicator());
          }
          if (state is RemoteNotificationError) {
            return const Center(child: Icon(Icons.refresh));
          }
          if (state is RemoteNotificationDone) {
            return NotificationWidget(notifications: state.notification!,);
          }
          return const SizedBox();
        });
  }
}
