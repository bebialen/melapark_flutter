//its just a abstract class
//real implementation is in data layer

import 'package:parkochi/core/resources/data_state.dart';

import '../models/getenterprisedetailsmodel.dart';


abstract class GetEnterpriseDetailsRepository {
  Future<DataState<GetEnterpriseDetailsResponse>> getEnterpriseDetails();
}
