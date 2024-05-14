import 'package:winpark/models/post/saveOrgDetailsModel.dart';

import '../core/resources/data_state.dart';
import '../models/post/DeleteOrgDetailsmodel.dart';


abstract class DeleteOrgDetailsRepository{
  Future<DataState <DeleteOrgDetailsResponse>>deleteOrgDetails(
      String?token,int?id

      );
}