import '../core/resources/data_state.dart';
import '../models/post/saveOrgDetailsModel.dart';
import '../repository/saveorgdetails_repository.dart';

class SaveOrgDetailsUsecase  {
  final SaveOrgDetailsRepository _saveOrgDetailsEntityRepository;

  SaveOrgDetailsUsecase(this._saveOrgDetailsEntityRepository);

  @override
  Future<DataState<SaveOrgDetailsApiResponse>> saveOrgDetails(String?token, String?orgid, String?email, String?empid, int?compid,int?edit,int?id) {
    return _saveOrgDetailsEntityRepository.saveOrgDetails( token, orgid, email, empid, compid, edit, id);
  }
}
