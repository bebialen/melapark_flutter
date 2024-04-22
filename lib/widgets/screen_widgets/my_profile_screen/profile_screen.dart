import 'package:flutter/material.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/org_info_card.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profileinfo_card.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_card.dart';

class ProfileWidget extends StatelessWidget {
  final ProfileResponse? profileDetailsApiResponse;

  const ProfileWidget({Key? key, this.profileDetailsApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (profileDetailsApiResponse == null ||
        !profileDetailsApiResponse!.status) {
      // Return a loading or error state widget here if necessary
      return Center(child: CircularProgressIndicator());
    }

    return Center(
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            PersonalInfoCard(
              profileName:
                  profileDetailsApiResponse!.userProfiles[0].fullName ?? "",
              email: profileDetailsApiResponse?.userProfiles[0].email ?? "",
              profileImage:
                  profileDetailsApiResponse?.userProfiles[0].imageUrl ?? "",
            ),
            VehicleInfoCard(
                vehicleNumber:
                    profileDetailsApiResponse?.vehicles[0].vehicleNo ?? ""),
            OrgInfoCard(
              email: profileDetailsApiResponse?.organizations[0].email ?? "",
              employeeId:
                  profileDetailsApiResponse?.organizations[0].empId ?? "",
              organisationName:
                  profileDetailsApiResponse?.organizations[0].orgName ?? "",
            )
          ],
        ),
      ),
    );
  }
}
