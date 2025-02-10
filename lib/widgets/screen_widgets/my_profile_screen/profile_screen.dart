import 'package:flutter/material.dart';
import 'package:parkochi/models/GetProfileDetails.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/org_info_card.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/profileinfo_card.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/vechicle_info_card.dart';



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
    // Define the default name
    const String defaultName = "Hi there!";

    // Get the name from the API response or fallback to the default name
    String displayName = profileDetailsApiResponse?.userProfiles[0].fullName?.isNotEmpty == true
        ? profileDetailsApiResponse!.userProfiles[0].fullName!
        : defaultName;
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
                    profileName: displayName,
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
                  Visibility(
                    visible: profileDetailsApiResponse!.organizations.isEmpty? false:true,
                    child: OrgInfoCard(
                      organizations:
                      profileDetailsApiResponse?.organizations ?? [],
                    ),)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
