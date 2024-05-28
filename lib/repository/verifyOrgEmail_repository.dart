import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';

import '../models/verifyOrgEmail.dart';

abstract class VerifyOrgEmailRepository {
  Future<DataState<VerifyEmailModel>> verifyOrgEmail();
}

