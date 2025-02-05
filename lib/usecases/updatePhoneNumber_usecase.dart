import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:parkochi/models/post/updatePhoneNumber_model.dart';
import 'package:parkochi/repository/UpdatePhoneNumber_repository.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';
import '../models/post/ChangeVehicleDetailsResponseModel.dart';
import '../models/post/savevehicledetails_response_model.dart';
import '../repository/changevehicledetails_repository.dart';
import '../repository/save_vehicleDetails_repository.dart';




//update phone number
class UpdatePhoneNumberUsecase{
  final UpdatePhoneNumberRepository _updatePhoneNumberEntityRepository;

  UpdatePhoneNumberUsecase(this._updatePhoneNumberEntityRepository);

  @override
  Future<DataState<UpdatePhoneNumberResponse>> updatePhoneNumber(String?phoneNumber, String?otp) {
    return _updatePhoneNumberEntityRepository.updatePhoneNumber(phoneNumber,otp);
  }
}