
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/widgets/notification.dart';
import 'package:parkochi/widgets/screen_builder.dart';
import '../blocks/notification/remote_notification_bloc.dart';
import '../blocks/notification/remote_notification_event.dart';
import '../blocks/notification/remote_notification_state.dart';
import '../core/constants/text_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../injection_container.dart';
import '../widgets/background_img_widget.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemoteNotificationBloc>(
    create: (context) => sl()..add(const GetNotification()),
      child: Stack(
        children: [
          Column(
            // decoration:
            //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
            children: [
              Expanded(
                  flex: 1,
                  child: ScreenBuilderWidget(
                    pageTitle:  Row(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.notifications,
                          style: TextStyle(color: booking_white,fontSize: 16,fontFamily: "Segoe UI "),
                        ),
                      ],
                    ),
                    child: _buildBody(),
                  ))
            ]),
          const BackgroundImageWidget(),
        ],
      ));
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
        return NotificationWidget(
          notificationApiResponse: state.notificationApiResponse,
        );
      }
      return const SizedBox();
    });
  }
}
