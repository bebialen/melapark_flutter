import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';

import '../models/getenterprisedetailsmodel.dart';
import '../repository/getenterprisedetails_repository.dart';

class GetEnterpriseDetailsUseCase
    implements UseCase<DataState<GetEnterpriseDetailsResponse>, void> {
  final GetEnterpriseDetailsRepository _getEnterpriseDetailsRepository;

  GetEnterpriseDetailsUseCase(this._getEnterpriseDetailsRepository);
  @override
  Future<DataState<GetEnterpriseDetailsResponse>> call({void params}) {
    return _getEnterpriseDetailsRepository.getEnterpriseDetails();
  }
}
