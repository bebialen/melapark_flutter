import 'package:parkochi/core/resources/data_state.dart';

import '../models/mybooking_detail_model.dart';

abstract class MyBookingDetailRepository {
  Future<DataState<MyBookingDetailApiResponse>> getMyBookingDetail(
      String bookingId);
}
