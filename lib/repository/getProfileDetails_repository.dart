import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/GetProfileDetails.dart';

abstract class GetProfileDetailsRepository {
  Future<DataState<List<GetProfileDetailsModel>>> getProfileDetails();
}
