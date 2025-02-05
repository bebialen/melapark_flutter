import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';

import '../models/getorgdetailsmodel.dart';
import '../repository/getorgdetails_repository.dart';

class GetOrgDetailsUseCase
    implements UseCase<DataState<GetOrgDetailsApiResponse>, void> {
  final GetOrgDetailsRepository _getOrgdetailsRepository;

  GetOrgDetailsUseCase(this._getOrgdetailsRepository);
  @override
  Future<DataState<GetOrgDetailsApiResponse>> call({void params}) {
    return _getOrgdetailsRepository.getOrgDetails();
  }
}
