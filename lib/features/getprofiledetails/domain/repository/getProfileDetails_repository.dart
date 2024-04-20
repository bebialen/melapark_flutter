import 'package:winpark/core/resources/data_state.dart';

import '../entity/getprofiledetailsentity.dart';

abstract class GetProfileDetailsRepository {
  Future<DataState<List<GetProfileDetailsEntity>>> getProfileDetails();
}
