import 'package:base_code/blocs/localization/app_localization.dart';
import 'package:base_code/global/app_colors.dart';
import 'package:base_code/global/enums.dart';
import 'package:base_code/widgets/base_view.dart';
import 'package:base_code/widgets/input_field.dart';
import 'package:base_code/widgets/primary_button.dart';
import 'package:base_code/widgets/vertical_space.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/authentication/authentication_bloc.dart';

class LoginPage extends BaseView {
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends BaseViewState {
  final loginKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final emailFocusNode = FocusNode();
  final passwordController = TextEditingController();
  final passwordFocusNode = FocusNode();

  @override
  Widget rootWidget(BuildContext context) => Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
            ),

            ///input fields
            Form(
                key: loginKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: InputField(
                        inputTitle: 'Email',
                        onChanged: (newValue) {
                          setState(() {});
                        },
                        controller: emailController,
                        onSubmitComplete: (String a) {
                          setState(() {});
                        },
                        onEditingComplete: () {
                          setState(() {});
                        },
                        validationType: ValidationType.email,
                      ),
                    ),
                    Center(
                      child: InputField(
                        inputTitle: 'Password',
                        onChanged: (newValue) {
                          setState(() {});
                        },
                        controller: passwordController,
                        onSubmitComplete: (String a) {
                          setState(() {});
                        },
                        onEditingComplete: () {
                          setState(() {});
                        },
                        validationType: ValidationType.normal,
                        obscureText: true,
                      ),
                    ),
                  ],
                )),
            VerticalSpace(),
            PrimaryButton(
              buttonText: '${AppLocalizations.of(context)!.translate("login")}',
              enabled: enableButton(),
              onPressed: () {
                ///change authentication status to authenticated
                context
                    .read<AuthenticationBloc>()
                    .add(const ChangeAuthentication());
              },
            ),
          ],
        ),
      );

  bool enableButton() {
    return (loginKey.currentState?.validate() ?? false);
  }
}
