
import 'package:winpark/models/post/savevehicledetails_response_model.dart';
import 'package:winpark/models/post/updatePhoneNumber_model.dart';

import '../core/resources/data_state.dart';



abstract class UpdatePhoneNumberRepository {
  Future<DataState<UpdatePhoneNumberResponse>> updatePhoneNumber(String?phoneNumber, String?otp);
}





