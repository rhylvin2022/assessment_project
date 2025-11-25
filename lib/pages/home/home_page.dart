import 'package:base_code/blocs/authentication/authentication_bloc.dart';
import 'package:base_code/blocs/localization/app_localization.dart';
import 'package:base_code/blocs/sample_bloc/sample_bloc_bloc.dart';
import 'package:base_code/global/app_colors.dart';
import 'package:base_code/widgets/base_view.dart';
import 'package:base_code/widgets/primary_button.dart';
import 'package:base_code/widgets/vertical_space.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:swagger/api.dart';

class HomePage extends BaseView {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends BaseViewState {
  List<SampleCharacter> characters = [];
  List<bool> expanded = [];
  bool loading = true;

  @override
  Widget rootWidget(BuildContext context) => MultiBlocListener(
        listeners: [
          BlocListener<SampleBlocBloc, SampleBlocState>(
              listener: (context, state) {
            if (state is GetSampleBlocSuccess) {
              hideLoadingDialog(context);
              setState(() {
                characters = state.response.results!;
                expanded = List<bool>.filled(characters.length, false);
                loading = false;
              });
            }
          }),
        ],
        child: Scaffold(
          backgroundColor: AppColors.white,
          body: Column(
            children: [
              VerticalSpace(
                spaceMultiplier: 0.1,
              ),

              ///buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  PrimaryButton(
                    removeArrowWidget: true,
                    buttonWidthRatio: 0.4,
                    buttonText:
                        '${AppLocalizations.of(context)!.translate("trigger_api")}',
                    onPressed: () {
                      showLoadingDialog(context);
                      context.read<SampleBlocBloc>().add(GetSampleBloc());
                    },
                  ),
                  PrimaryButton(
                    removeArrowWidget: true,
                    buttonWidthRatio: 0.4,
                    buttonText:
                        '${AppLocalizations.of(context)!.translate("logout")}',
                    onPressed: () {
                      context
                          .read<AuthenticationBloc>()
                          .add(AuthenticationLogoutRequested());
                    },
                  ),
                ],
              ),
              VerticalSpace(),
              Expanded(
                child: ListView.builder(
                  itemCount: characters.length,
                  itemBuilder: (context, index) {
                    final c = characters[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            leading: Image.network(
                              c.image!,
                              width: 60,
                              height: 60,
                            ),
                            title: Text(c.name!),
                            subtitle: Text(c.species!),
                            trailing: TextButton(
                              onPressed: () {
                                setState(
                                    () => expanded[index] = !expanded[index]);
                              },
                              child: Text(
                                expanded[index]
                                    ? 'Hide Details'
                                    : 'More Details',
                              ),
                            ),
                          ),
                          if (expanded[index])
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Status: ${c.status!}'),
                                  Text('Gender: ${c.gender!}'),
                                  Text('Origin: ${c.origin!.name!}'),
                                  Text('Location: ${c.location!.name!}'),
                                ],
                              ),
                            )
                        ],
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
