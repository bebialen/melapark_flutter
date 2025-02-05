import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:parkochi/models/post/sendOtp_model.dart';
import 'package:parkochi/repository/UpdatePhoneNumber_repository.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';
import '../models/post/ChangeVehicleDetailsResponseModel.dart';
import '../models/post/savevehicledetails_response_model.dart';
import '../repository/changevehicledetails_repository.dart';
import '../repository/save_vehicleDetails_repository.dart';
import '../repository/sendOtp_repository.dart';




//update phone number
class SendOtpUsecase{
  final SendOtpRepository _sendOtpEntityRepository;

  SendOtpUsecase(this._sendOtpEntityRepository);

  @override
  Future<DataState<SendOtpResponse>> sendOtp(String?phone) {
    return _sendOtpEntityRepository.sendOtp(phone);
  }
}
