import 'package:electronic_store/core/assets/images.dart';
import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:electronic_store/core/utilies/dialog_helper.dart';
import 'package:electronic_store/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:electronic_store/core/utilies/snackbar_helper.dart';
import 'package:electronic_store/features/authentication/presentation/screens/home_screen.dart';
import 'package:electronic_store/features/authentication/presentation/screens/register_screen.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/custom_column_helper.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/custom_material_button.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/custom_textformfield_helper.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/CustomBottomNavigatonBarInkWell.dart';
import 'package:electronic_store/core/utilies/validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String routeName = 'loginScreen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            DialogHelper.showLoadingDialog(context);
          }

          if (state is AuthSuccess) {
            DialogHelper.hideDialog(context);

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          }

          if (state is AuthError) {
            DialogHelper.hideDialog(context);

            SnackBarHelper.showSnackBar(
              context: context,
              message: state.message,
            );
          }
        },

        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: loginFormKey,
              child: Column(
                spacing: 10,
                children: [
                  SizedBox(height: 50),
                  CustomColumnHelper(
                    image: AppImages.signUp,
                    title: "مرحباً بك ",
                    subTitle: "سجل الدخول لمتابعة التسوق",
                  ),

                  CustomTextformfieldHelper(
                    prefixIcon: const Icon(Icons.email_outlined),
                    controller: emailController,
                    hintText: 'البريد الإلكتروني',
                    validator: Validator.validateEmail,
                  ),

                  CustomTextformfieldHelper(
                    prefixIcon: const Icon(Icons.lock_outline),
                    controller: passwordController,
                    hintText: 'كلمة المرور',
                    isPassword: true,
                    validator: Validator.validatePassword,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          SnackBarHelper.showSnackBar(
                            context: context,
                            message:
                                'ميزة استعادة كلمة المرور غير متاحة حالياً',
                          );
                        },
                        child: const Text(
                          "نسيت كلمة المرور؟",
                          style: TextStyle(color: AppColors.title),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  CustomMaterialButton(
                    title: 'تسجيل الدخول',
                    onPressed: () {
                      if (loginFormKey.currentState!.validate()) {
                        context.read<AuthCubit>().login(
                          email: emailController.text.trim(),
                          password: passwordController.text.trim(),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavigatonBarInkWell(
        text1: 'ليس لديك حساب؟',
        text2: 'انشاء حساب  جديد',
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => RegisterScreen()),
          );
        },
      ),
    );
  }

  // void _login() async {
  //   if (loginFormKey.currentState!.validate()) {
  //     AppDialog.showLoadingDialog(context);
  //     final login = await Auth.userLogin(
  //       email: emailController.text,
  //       password: passwordController.text,
  //     );
  //     Navigator.pop(context);

  //     switch (login) {
  //       case SuccessState<String>():
  //         Navigator.push(
  //           context,
  //           MaterialPageRoute(builder: (context) => HomeScreen()),
  //         );
  //       case ErrorState<String>():
  //         AppDialog.showErrorDialog(context, login.errorMessage);
  //     }
  //   }
  // }
}
