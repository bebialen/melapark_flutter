import 'package:flutter/material.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/org_info_card.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profileinfo_card.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_card.dart';

class ProfileWidget extends StatelessWidget {
  final GetProfileDetailsModel? profileDetailsApiResponse;

  const ProfileWidget({Key? key, this.profileDetailsApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (profileDetailsApiResponse == null || !profileDetailsApiResponse!.status) {
      // Return a loading or error state widget here if necessary
      return Center(child: CircularProgressIndicator());
    }

    final UserProfile userProfile =
    UserProfile.fromJson(profileDetailsApiResponse!.response[0][0]);
    final Vehicle vehicle =
    Vehicle.fromJson(profileDetailsApiResponse!.response[1][0]);
    final Organization organization =
    Organization.fromJson(profileDetailsApiResponse!.response[2][0]);

    return Center(
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 60, 10, 0),
        child: Column(
          children: [
            PersonalInfoCard(
              profileName: userProfile.fullname,
              email: userProfile.email,
              profileImage: userProfile.imageUrl,
            ),
            VehicleInfoCard(vehicleNumber: vehicle.vehicleNo),
            OrgInfoCard(
              email: organization.email,
              employeeId: organization.empId,
              organisationName: organization.orgName,
            )
          ],
        ),
      ),
    );
  }
}
