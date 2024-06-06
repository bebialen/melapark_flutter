import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/org_info_card.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profileinfo_card.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_card.dart';

import '../../../core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ProfileWidget extends StatelessWidget {
  final ProfileResponse? profileDetailsApiResponse;

  const ProfileWidget({Key? key, this.profileDetailsApiResponse})
      : super(key: key);



  @override
  Widget build(BuildContext context) {
    if (profileDetailsApiResponse == null ||
        !profileDetailsApiResponse!.status) {
      // Return a loading or error state widget here if necessary
      return const Center(child: CircularProgressIndicator());
    }

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,

      padding: EdgeInsets.zero,
      margin: EdgeInsets.only(top: 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
              child: Column(
                children: [
                  PersonalInfoCard(
                    profileName:
                        profileDetailsApiResponse?.userProfiles[0].fullName ??
                            "",
                    email:
                        profileDetailsApiResponse?.userProfiles[0].email ?? "",
                    phone:
                        profileDetailsApiResponse?.userProfiles[0].phone ?? "",
                    profileImage:
                        profileDetailsApiResponse?.userProfiles[0].imageUrl ??
                            "",
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  VehicleInfoCard(
                    // vehicles: [],
                    vehicles: profileDetailsApiResponse?.vehicles ?? [],
                    // vehicleNumbers: profileDetailsApiResponse!.vehicles
                    //     .map((vehicle) => vehicle.vehicleNo ?? "")
                    //     .toList(),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  OrgInfoCard(
                    organizations:
                        profileDetailsApiResponse?.organizations ?? [],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
