import 'package:winpark/models/mybooking_detail_model.dart';
import 'package:winpark/repository/mybookingdetail_repository.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';

class GetMyBookingDetailUseCase
    implements UseCase<DataState<MyBookingDetailApiResponse>, void> {
  final MyBookingDetailRepository _myBookingDetailRepository;

  GetMyBookingDetailUseCase(this._myBookingDetailRepository);
  @override
  Future<DataState<MyBookingDetailApiResponse>> call({void params}) {
    return _myBookingDetailRepository.getMyBookingDetail();
  }
}
