import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';

import '../models/getcompanydetailsmodel.dart';
import '../repository/getcompanydetails_repository.dart';

class GetCompanyDetailsUseCase
    implements UseCase<DataState<GetCompanyDetailsApiResponse>, void> {
  final GetCompanyDetailsRepository _getCompanyDetailsRepository;

  GetCompanyDetailsUseCase(this._getCompanyDetailsRepository);
  @override
  Future<DataState<GetCompanyDetailsApiResponse>> call({void params}) {
    return _getCompanyDetailsRepository.getCompanyDetails('');
  }

  Future<DataState<GetCompanyDetailsApiResponse>> getData(String orgId) {
    return _getCompanyDetailsRepository.getCompanyDetails(orgId);
  }
}
