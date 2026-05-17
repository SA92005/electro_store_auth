import 'package:electronic_store/core/assets/images.dart';
import 'package:electronic_store/core/utilies/dialog_helper.dart';
import 'package:electronic_store/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:electronic_store/core/utilies/snackbar_helper.dart';
import 'package:electronic_store/core/utilies/validator.dart';
import 'package:electronic_store/features/authentication/presentation/screens/home_screen.dart';
import 'package:electronic_store/features/authentication/presentation/screens/login_screen.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/custom_column_helper.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/custom_material_button.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/custom_row_checkbox.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/custom_textformfield_helper.dart';
import 'package:electronic_store/features/authentication/presentation/widgets/CustomBottomNavigatonBarInkWell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  static const String routeName = 'registerScreen';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  bool fs = false;

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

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
              key: registerFormKey,
              child: Column(
                spacing: 5,
                children: [
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.1),
                  CustomColumnHelper(
                    image: AppImages.signUp,
                    title: 'إنشاء حساب جديد',
                    subTitle: 'أنشئ حسابك واستمتع بالتجربة',
                  ),
                  CustomTextformfieldHelper(
                    prefixIcon: const Icon(Icons.person_outline),
                    controller: userNameController,
                    hintText: 'الاسم الكامل',
                    validator: Validator.validateName,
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
                  CustomTextformfieldHelper(
                    prefixIcon: const Icon(Icons.lock_outline),
                    controller: confirmPasswordController,
                    hintText: 'تأكيد كلمة المرور',
                    isPassword: true,
                    validator: (val) => Validator.validateConfirmPassword(
                      val,
                      passwordController.text,
                    ),
                  ),
                  CustomRowCheckbox(
                    fs: fs,
                    onChanged: (val) {
                      setState(() {
                        fs = val!;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  CustomMaterialButton(
                    title: 'إنشاء حساب',
                    onPressed: () {
                      if (registerFormKey.currentState!.validate() && fs) {
                        context.read<AuthCubit>().register(
                          fullName: userNameController.text.trim(),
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
        text1: 'لديك حساب بالفعل؟',
        text2: 'تسجيل الدخول',
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        },
      ),
    );
  }
}
