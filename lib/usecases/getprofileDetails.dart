import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/repository/getProfileDetails_repository.dart';

class GetProfileDetailsUsecase
    implements UseCase<DataState<List<GetProfileDetailsModel>>, void> {
  final GetProfileDetailsRepository _getProfileEntityRepository;

  GetProfileDetailsUsecase(this._getProfileEntityRepository);

  @override
  Future<DataState<List<GetProfileDetailsModel>>> call({void params}) {
    return _getProfileEntityRepository.getProfileDetails();
  }
}
