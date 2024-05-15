import 'package:winpark/core/resources/data_state.dart';

import '../models/getcompanydetailsmodel.dart';
import '../models/getenterprisedetailsmodel.dart';

abstract class GetCompanyDetailsRepository {
  Future<DataState<GetCompanyDetailsApiResponse>> getCompanyDetails(
      String orgId);
}
