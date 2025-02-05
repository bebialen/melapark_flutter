import 'package:parkochi/models/post/sendOtp_model.dart';

import '../core/resources/data_state.dart';





abstract class SendOtpRepository {
  Future<DataState<SendOtpResponse>> sendOtp(
       String?phone
      );
}
