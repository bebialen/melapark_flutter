import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';
import 'package:parkochi/models/GetProfileDetails.dart';
import 'package:parkochi/repository/getProfileDetails_repository.dart';

class GetProfileDetailsUsecase
    implements UseCase<DataState<ProfileResponse>, void> {
  final GetProfileDetailsRepository _getProfileEntityRepository;

  GetProfileDetailsUsecase(this._getProfileEntityRepository);

  @override
  Future<DataState<ProfileResponse>> call({void params}) {
    return _getProfileEntityRepository.getProfileDetails();
  }
}
