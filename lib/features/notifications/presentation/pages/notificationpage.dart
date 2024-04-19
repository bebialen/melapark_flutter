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
      appBar: _buildAppbar(),
      body: _buildBody(),
    );
  }

  _buildAppbar() {
    return AppBar(
      title: const Text(
        'Notifications',
        style: TextStyle(color: Colors.black),
      ),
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
