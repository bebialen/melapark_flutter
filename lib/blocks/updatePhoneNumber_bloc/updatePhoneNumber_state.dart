import 'package:dio/dio.dart';
import 'package:parkochi/models/post/updatePhoneNumber_model.dart';


abstract class RemoteUpdatePhoneNumberState {
  final UpdatePhoneNumberResponse? updatePhoneNumberResponse;
  final DioException? error;

  const RemoteUpdatePhoneNumberState({this.updatePhoneNumberResponse, this.error});
}

class RemoteUpdatePhoneNumberLoading extends RemoteUpdatePhoneNumberState {
  const RemoteUpdatePhoneNumberLoading();
}

class RemoteUpdatePhoneNumberDone extends RemoteUpdatePhoneNumberState {
  const RemoteUpdatePhoneNumberDone(UpdatePhoneNumberResponse updatePhoneNumberResponse) : super(updatePhoneNumberResponse: updatePhoneNumberResponse);


}

class RemoteUpdatePhoneNumberError extends RemoteUpdatePhoneNumberState {
  const RemoteUpdatePhoneNumberError(DioException error) : super(error: error);
}
class RemoteUpdatePhoneNumberValidation extends RemoteUpdatePhoneNumberState{
  const RemoteUpdatePhoneNumberValidation(): super();
}









