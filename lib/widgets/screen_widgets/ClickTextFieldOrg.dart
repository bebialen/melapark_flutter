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
import 'package:winpark/widgets/screen_widgets/searchbuttonorg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../core/constants/text_constants.dart';

class ClickTextFieldOrg extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final enterpriseNameController =
        TextEditingController(text: EnterpriseName ?? '');
    final organizationNameController =
        TextEditingController(text: OrganizationName ?? '');
    // return Form(
    return Form(
      key: formKey,
      child: Expanded(
        child: Column(
          children: [
            Material(
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: TextFormField(
                  onTap: () async {
                    if (isEditable) {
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
                  readOnly: true,
                  controller:
                      enterpriseNameController, // Use the controller here,
                  decoration: InputDecoration(
                    hintText: EnterpriseName ?? '',
                    labelText: AppLocalizations.of(context)!.enterpriseName,
                    hintStyle: const TextStyle(fontSize: 14),
                    filled: true,
                    fillColor: booking_white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    suffixIcon: const Icon(Icons.arrow_drop_down),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.
                      emptyEntp;
                    }
                    return null;
                  },
                ),
              ),
            ),
            //      ),
            const SizedBox(height: 20),
            Material(
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: TextFormField(
                  onTap: () async {
                    if (isEditable) {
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
                      return AppLocalizations.of(context)!.
                      orgEmpty;
                    }
                    return null;
                  },
                  enableInteractiveSelection: false,
                  readOnly: true,
                  controller:
                      organizationNameController, // Use the controller here
                  decoration: InputDecoration(
                    hintText: OrganizationName ?? '',
                    labelText: AppLocalizations.of(context)!.organizationName,
                    hintStyle: const TextStyle(fontSize: 14),
                    filled: true,
                    fillColor: booking_white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    suffixIcon: const Icon(Icons.arrow_drop_down),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildTextFormField(
              hintText: OrganizationEmail ?? '',
              labelText: AppLocalizations.of(context)!.organizationEmail,
              controller: TextEditingController(text: OrganizationEmail ?? ''),
              onChanged: (String text) {
                context
                    .read<RemoteSaveOrgDetailsBloc>()
                    .add(OnChangeEmail(text));
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.
                  orgEmailEmpty;
                }
                final emailRegex = RegExp(
                  r'^[a-zA-Z0-9.a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+$',
                );
                if (!emailRegex.hasMatch(value)) {
                  return AppLocalizations.of(context)!.
                  invalidEmail;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            _buildTextFormField(
              hintText: AppLocalizations.of(context)!.employeeId ?? '',
              labelText: AppLocalizations.of(context)!.employeeIdLabel,
              controller: TextEditingController(text: EmployeeId ?? ''),
              onChanged: (String text) {
                context
                    .read<RemoteSaveOrgDetailsBloc>()
                    .add(OnChangeEmpid(text));
              },
            )
          ],
        ),
      ),
    );
    //  );
  }

  Widget _buildTextFormField(
      {required String hintText,
      required String labelText,
      required TextEditingController controller,
      required Function(String text) onChanged,
      String? Function(String?)? validator}) {
    return Material(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        child: TextFormField(
          onChanged: onChanged,
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText ?? '',
            labelText: labelText ?? '',
            filled: true,
            fillColor: booking_white,
            labelStyle: const TextStyle(fontSize: 14),
            hintStyle: const TextStyle(fontSize: 14),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: background_black),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: booking_green),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: booking_green),
            ),
          ),
        ),
      ),
    );
  }
}
