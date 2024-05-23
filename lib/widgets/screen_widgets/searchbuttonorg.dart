import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/getenterprisedetails/remote_geteneterprisedetails_state.dart';
import 'package:winpark/blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import 'package:winpark/blocks/getenterprisedetails/remote_getenterprisedetails_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/models/getcompanydetailsmodel.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../models/getenterprisedetailsmodel.dart';

class SearchBarApp extends StatefulWidget {
  const SearchBarApp({Key? key}) : super(key: key);

  @override
  State<SearchBarApp> createState() => _SearchBarAppState();
}

class _SearchBarAppState extends State<SearchBarApp> {
  TextEditingController _controller = TextEditingController();
  List<Organization>? _filteredOrganizations;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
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
            Material(
              child: TextFormField(
                controller: _controller,
                onChanged: (_) {
                  setState(() {}); // Trigger rebuild to update filtered list
                },
                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.
                  searchHere,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(0),
                    borderSide: const BorderSide(color: background_black),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15, // Adjust the vertical padding as needed
                    horizontal: 20, // Adjust the horizontal padding as needed
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<RemoteGetEnterpriseDetailsBloc,
                  RemoteGetEnterpriseDetailsState>(
                builder: (_context, state) {
                  _filteredOrganizations =
                      _filterOrganizations(state.getEnterpriseDetailsApiResponse?.organizations ?? []);
                  return Material(
                    child: ListView.separated(
                      itemCount: _filteredOrganizations?.length ?? 0,
                      separatorBuilder: (context, index) => const Divider(
                        height: 0.5, // Specify the height of the divider
                      ), // Add a divider between each item
                      itemBuilder: (__context, index) {
                        return Material(
                          child: ListTile(
                            onTap: () {
                              context.pop(_filteredOrganizations?[index]);
                            },
                            title: Text(_filteredOrganizations?[index].orgname ?? ''),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Organization> _filterOrganizations(List<Organization> organizations) {
    final String query = _controller.text.toLowerCase();
    return organizations.where((organization) => organization.orgname?.toLowerCase().contains(query) ?? false).toList();
  }

}
