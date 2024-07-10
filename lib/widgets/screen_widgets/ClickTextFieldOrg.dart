import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/getcompanydetails/remote_getcompanydetails_bloc.dart';
import 'package:winpark/blocks/getcompanydetails/remote_getcompanydetails_event.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_event.dart';
import 'package:winpark/models/getcompanydetailsmodel.dart';
import 'package:winpark/models/getenterprisedetailsmodel.dart';
import '../../core/constants/Ui_Colors.dart';
import '../../core/constants/router_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ClickTextFieldOrg extends StatefulWidget {
  final String EnterpriseName;
  final String OrganizationName;
  final String OrganizationEmail;
  final String EmployeeId;
  final bool isEditable;
  final GlobalKey<FormState> formKey;

  const ClickTextFieldOrg({
    Key? key,
    required this.EnterpriseName,
    required this.OrganizationName,
    required this.OrganizationEmail,
    required this.EmployeeId,
    required this.formKey,
    this.isEditable = true, // Default is editable
  }) : super(key: key);

  @override
  ClickTextFieldOrgState createState() => ClickTextFieldOrgState();
}

class ClickTextFieldOrgState extends State<ClickTextFieldOrg> {
  late TextEditingController enterpriseNameController;
  late TextEditingController organizationNameController;
  late TextEditingController organizationEmailController;
  late TextEditingController employeeIdController;

  @override
  void initState() {
    super.initState();
    enterpriseNameController =
        TextEditingController(text: widget.EnterpriseName ?? '');
    organizationNameController =
        TextEditingController(text: widget.OrganizationName ?? '');
    organizationEmailController =
        TextEditingController(text: widget.OrganizationEmail ?? '');
    employeeIdController = TextEditingController(text: widget.EmployeeId ?? '');

    print('widget.EnterpriseName----${enterpriseNameController}');
    print('widget.employeeIdController----${employeeIdController}');
    print(
        'widget.organizationEmailController----${organizationEmailController}');
  }

  @override
  void dispose() {
    enterpriseNameController.dispose();
    organizationNameController.dispose();
    organizationEmailController.dispose();
    employeeIdController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ClickTextFieldOrg oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.EnterpriseName != oldWidget.EnterpriseName) {
      enterpriseNameController.text = widget.EnterpriseName;
    }
    if (widget.OrganizationName != oldWidget.OrganizationName) {
      organizationNameController.text = widget.OrganizationName;
    }
    if (widget.OrganizationEmail != oldWidget.OrganizationEmail) {
      organizationEmailController.text = widget.OrganizationEmail;
    }
    if (widget.EmployeeId != oldWidget.EmployeeId) {
      employeeIdController.text = widget.EmployeeId;
    }
  }

  @override
  Widget build(BuildContext context) {
    // final enterpriseNameController =
    // TextEditingController(text: widget.EnterpriseName ?? '');
    // final organizationNameController =
    // TextEditingController(text:widget.OrganizationName ?? '');

    return Form(
      key: widget.formKey,
      child: Expanded(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: TextFormField(
                onTap: () async {
                  if (widget.isEditable) {
                    FocusScope.of(context).requestFocus(FocusNode());

                    Organization? organization = await context
                        .pushNamed<Organization>(RouterPath.searchpage);
                    if (organization != null && context.mounted) {
                      enterpriseNameController.text =
                          organization.orgname ?? "";
                      organizationNameController.text = "";
                      context
                          .read<RemoteSaveOrgDetailsBloc>()
                          .add(OnChangeCompid(null));

                      context
                          .read<RemoteGetCompanyDetailsBloc>()
                          .add(getCompanyDetails(organization.orgid ?? ""));
                      context
                          .read<RemoteSaveOrgDetailsBloc>()
                          .add(OnChangeOrgid(organization.orgid ?? ""));
                    }
                  }
                },
                enableInteractiveSelection: false,
                //   readOnly: true,
                readOnly:
                    !widget.isEditable, // Changed to match the isEditable flag

                controller: enterpriseNameController,
                style: TextStyle(
                  color: widget.isEditable
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
                ),
                decoration: InputDecoration(
                  hintText: widget.EnterpriseName ?? '',
                  labelText: AppLocalizations.of(context)!.enterpriseName,
                  hintStyle: const TextStyle(fontSize: 14),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  labelStyle: const TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                      fontFamily: 'Montserrat-Regular'),
                  floatingLabelStyle: TextStyle(color: booking_green),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: booking_grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide:
                        BorderSide(color: Theme.of(context).indicatorColor),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: booking_grey,
                    ),
                  ),
                  suffixIcon: const Icon(Icons.arrow_drop_down),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppLocalizations.of(context)!.emptyEntp;
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: TextFormField(
                onTap: () async {
                  if (widget.isEditable) {
                    FocusScope.of(context).requestFocus(FocusNode());

                    CompanyDetails? company = await context
                        .pushNamed<CompanyDetails>(RouterPath.searchpageb);
                    if (company != null) {
                      organizationNameController.text = company.orgname ?? "";
                      if (context.mounted) {
                        context
                            .read<RemoteSaveOrgDetailsBloc>()
                            .add(OnChangeCompid(company.orgid ?? 0));
                      }
                    }
                  }
                },

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppLocalizations.of(context)!.orgEmpty;
                  }
                  return null;
                },
                enableInteractiveSelection: false,
                readOnly:
                    !widget.isEditable, // Changed to match the isEditable flag
                //readOnly: true,
                controller: organizationNameController,
                style: TextStyle(
                  color: widget.isEditable
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
                ),
                decoration: InputDecoration(
                  hintText: widget.OrganizationName ?? '',
                  labelText: AppLocalizations.of(context)!.organizationName,
                  labelStyle: const TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                      fontFamily: 'Montserrat-Regular'),
                  hintStyle: const TextStyle(fontSize: 14),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  floatingLabelStyle: TextStyle(color: booking_green),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: booking_grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide:
                        BorderSide(color: Theme.of(context).indicatorColor),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: booking_grey,
                    ),
                  ),
                  suffixIcon: const Icon(Icons.arrow_drop_down),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildTextFormField(
              context: context,
              // hintText: widget.OrganizationEmail ?? '',
              hintText: '',
              labelText: AppLocalizations.of(context)!.organizationEmail,
              //  controller: TextEditingController(text: widget.OrganizationEmail ?? ''),

              controller: organizationEmailController,
              onChanged: (String text) {
                context
                    .read<RemoteSaveOrgDetailsBloc>()
                    .add(OnChangeEmail(text));
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.orgEmailEmpty;
                }
                final emailRegex = RegExp(
                  r'^[a-zA-Z0-9.a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+$',
                );
                if (!emailRegex.hasMatch(value)) {
                  return AppLocalizations.of(context)!.invalidEmail;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            _buildTextFormField(
              context: context,
              hintText: '',
              // hintText: AppLocalizations.of(context)!.employeeId ?? '',
              labelText: AppLocalizations.of(context)!.employeeIdLabel,
              //  controller: TextEditingController(text: widget.EmployeeId ?? ''),
              controller: employeeIdController,
              onChanged: (String text) {
                context
                    .read<RemoteSaveOrgDetailsBloc>()
                    .add(OnChangeEmpid(text));
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return null; // Allow null values
                }
                if (RegExp(r'^0+$').hasMatch(value)) {
                  return AppLocalizations.of(context)!
                      .invalidEmployeeId; // Assume you have this in your localization file
                }
                final employeeIdRegex = RegExp(
                  r'^[a-zA-Z0-9]{2,10}$',
                );
                if (!employeeIdRegex.hasMatch(value)) {
                  return AppLocalizations.of(context)!
                      .invalidEmployeeId; // Assume you have this in your localization file
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required BuildContext context,
    required String hintText,
    required String labelText,
    required TextEditingController controller,
    required Function(String text) onChanged,
    String? Function(String?)? validator,
  }) {
    return Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Theme.of(context).indicatorColor,
            selectionColor: Theme.of(context).indicatorColor.withOpacity(0.5), // Color of the selected text background
            selectionHandleColor: Theme.of(context).indicatorColor, // Color of the text selection handles
          ),
        ),
    child:  Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: TextFormField(
        onChanged: onChanged,
        controller: controller,
        validator: validator,

        decoration: InputDecoration(
          hintText: hintText,
          labelText: labelText,
          labelStyle: const TextStyle(
              fontSize: 15,
              color: Colors.grey,
              fontFamily: 'Montserrat-Regular'),
          hintStyle: const TextStyle(fontSize: 15),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          floatingLabelStyle: TextStyle(color: booking_green),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: booking_grey,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Theme.of(context).indicatorColor),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: booking_grey,
            ),
          ),
        ),
      ),
    ),
    );
  }

  void clearTextFields() {
    enterpriseNameController.clear();
    organizationNameController.clear();
    organizationEmailController.clear();
    employeeIdController.clear();
  }
}
