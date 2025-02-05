import 'package:parkochi/models/post/RefundRequestedModel.dart';

import '../core/resources/data_state.dart';

abstract class RefundRequestedRepository {

  Future<DataState<RefundRequestedApiResponse>> refundRequested(String? bookingid,
      String? payid, String? amount, String? charges, String? canceltime);

}