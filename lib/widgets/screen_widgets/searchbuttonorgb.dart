import 'package:parkochi/core/constants/text_constants.dart';

import '../../blocks/getcompanydetails/remote_getcompanydetails_bloc.dart';
import '../../models/GetProfileDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/blocks/getcompanydetails/remote_getcompanydetails_bloc.dart';
import 'package:parkochi/blocks/getcompanydetails/remote_getcompanydetails_state.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_geteneterprisedetails_state.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_getenterprisedetails_event.dart';
import 'package:parkochi/blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/models/getcompanydetailsmodel.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../models/getenterprisedetailsmodel.dart';
class SearchOrganizations extends StatefulWidget {
  const SearchOrganizations({Key? key}) : super(key: key);

  @override
  State<SearchOrganizations> createState() => _SearchOrganizationsState();
}

class _SearchOrganizationsState extends State<SearchOrganizations> {
  TextEditingController _controller = TextEditingController();
  List<CompanyDetails> _filteredOrganizations = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: booking_white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,color: booking_green,),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: _controller,
              onChanged: _filterOptions,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.
                searchHere,hintStyle: TextStyle(fontFamily: "Segoe UI",color: booking_grey500),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                  borderSide: const BorderSide(color: background_black),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 20,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<RemoteGetCompanyDetailsBloc,
                  RemoteGetCompanyDetailsState>(
                builder: (_context, state) {
                  if (state is RemoteGetCompanyDetailsDone) {
                    _filteredOrganizations = _filterOrganizations(
                        state.getCompanyDetailsApiResponse?.getCompanyDetails ??  [],
                        _controller.text);
                  }
                  return ListView.separated(
                    itemCount: _filteredOrganizations.length,
                    separatorBuilder: (context, index) => const Divider(
                      height: 0.5,
                    ),
                    itemBuilder: (__context, index) {
                      final organization = _filteredOrganizations[index];
                      return ListTile(
                        onTap: () {
                          Navigator.of(context).pop(organization);
                        },
                        title: Text(organization.orgname ?? '',),
                        titleTextStyle: TextStyle(
                          color:  Theme.of(context).primaryColor,fontFamily: "Segoe UI",
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _filterOptions(String query) {
    setState(() {
      // Rebuild the widget when the query changes
    });
  }

  List<CompanyDetails> _filterOrganizations(
      List<CompanyDetails> organizations, String query) {
    if (query.isEmpty) {
      return organizations; // Return all organizations if query is empty
    }
    return organizations
        .where((organization) =>
    organization.orgname
        ?.toLowerCase()
        .contains(query.toLowerCase()) ??
        false)
        .toList();
  }
}
