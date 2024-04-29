import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';

import '../models/getenterprisedetailsmodel.dart';
import '../repository/getenterprisedetails_repository.dart';

class GetEnterpriseDetailsUseCase
    implements UseCase<DataState<GetEnterpriseDetailsApiResponse>, void> {
  final GetEnterpriseDetailsRepository _getEnterpriseDetailsRepository;

  GetEnterpriseDetailsUseCase(this._getEnterpriseDetailsRepository);
  @override
  Future<DataState<GetEnterpriseDetailsApiResponse>> call({void params}) {
    return _getEnterpriseDetailsRepository.getEnterpriseDetails();
  }
}
