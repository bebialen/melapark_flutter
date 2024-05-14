import '../core/resources/data_state.dart';
import '../models/post/DeleteOrgDetailsmodel.dart';
import '../models/post/saveOrgDetailsModel.dart';
import '../repository/deleteorgdetails_repository.dart';
import '../repository/saveorgdetails_repository.dart';

class DeleteOrgDetailsUsecase  {
  final DeleteOrgDetailsRepository _deleteOrgDetailsRepository;

  DeleteOrgDetailsUsecase( this._deleteOrgDetailsRepository);

  @override
  Future<DataState<DeleteOrgDetailsResponse>> deleteOrgDetails(String?token,int?id) {
    return _deleteOrgDetailsRepository.deleteOrgDetails( token,id);
  }
}
