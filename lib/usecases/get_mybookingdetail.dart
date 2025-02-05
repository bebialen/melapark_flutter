import 'package:parkochi/models/mybooking_detail_model.dart';
import 'package:parkochi/repository/mybookingdetail_repository.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';

class MyBookingDetailParams {
  final String bookingId;

  MyBookingDetailParams({required this.bookingId});
}

class GetMyBookingDetailUseCase
    implements
        UseCase<DataState<MyBookingDetailApiResponse>, MyBookingDetailParams> {
  final MyBookingDetailRepository _myBookingDetailRepository;

  GetMyBookingDetailUseCase(this._myBookingDetailRepository);
  @override
  Future<DataState<MyBookingDetailApiResponse>> call(
      {MyBookingDetailParams? params}) {
    return _myBookingDetailRepository
        .getMyBookingDetail(params?.bookingId ?? "");
  }
}
