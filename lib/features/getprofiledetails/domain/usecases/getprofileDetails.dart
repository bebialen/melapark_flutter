import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/features/getprofiledetails/domain/repository/getProfileDetails_repository.dart';

import '../entity/getprofiledetailsentity.dart';

class GetProfileDetailsUsecase
    implements UseCase<DataState<List<GetProfileDetailsEntity>>,void> {
  final GetProfileDetailsRepository _getProfileEntityRepository;

  GetProfileDetailsUsecase(this._getProfileEntityRepository);

  @override
  Future<DataState<List<GetProfileDetailsEntity>>> call({void params}) {
    return _getProfileEntityRepository.getProfileDetails();
  }

}