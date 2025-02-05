import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/GetProfileDetails.dart';

abstract class GetProfileDetailsRepository {
  Future<DataState<ProfileResponse>> getProfileDetails();
}


