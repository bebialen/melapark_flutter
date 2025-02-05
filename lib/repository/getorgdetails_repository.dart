//its just a abstract class
//real implementation is in data layer

import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/booking_detail_model.dart';

import '../models/getorgdetailsmodel.dart';

abstract class GetOrgDetailsRepository {
  Future<DataState<GetOrgDetailsApiResponse>> getOrgDetails();
}
