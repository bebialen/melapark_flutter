import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';
import 'package:winpark/models/verifyEmail.dart';
import 'package:winpark/repository/getProfileDetails_repository.dart';
import 'package:winpark/repository/getVehicleDetails_repository.dart';

import '../models/verifyOrgEmail.dart';
import '../repository/verifyOrgEmail_repository.dart';

class VerifyOrgEmailUsecase
    implements UseCase<DataState<VerifyEmailModel>, void> {
  final VerifyOrgEmailRepository _verifyOrgEmailRepository;

  VerifyOrgEmailUsecase(this._verifyOrgEmailRepository);

  @override
  Future<DataState<VerifyEmailModel>> call({void params}) {
    return _verifyOrgEmailRepository.verifyOrgEmail();
  }
}
