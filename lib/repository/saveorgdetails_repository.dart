import 'package:winpark/models/post/saveOrgDetailsModel.dart';

import '../core/resources/data_state.dart';


abstract class SaveOrgDetailsRepository{
  Future<DataState <SaveOrgDetailsApiResponse>>saveOrgDetails(
      String?token, String?orgid, String?email, String?empid, int?compid,int?edit,int?id

      );
}