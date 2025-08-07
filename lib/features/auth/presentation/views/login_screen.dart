import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/common/utils/layout_constants.dart';
import 'package:getx_clean_architecture/common/widget/buttons/main_button.dart';
import 'package:getx_clean_architecture/common/widget/custom_form_field.dart';
import 'package:getx_clean_architecture/common/widget/custom_checkbox.dart';
import 'package:getx_clean_architecture/core/extension/string_validator_extension.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/di.dart';
import 'package:getx_clean_architecture/features/auth/presentation/controllers/auth_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = true;
  bool _rememberMe = false;

  // Initialize auth controller
  late final AuthController authController;

  @override
  void initState() {
    super.initState();
    // Get or put the auth controller
    authController = Get.put(getIt<AuthController>());
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      authController.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        rememberMe: _rememberMe,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.black,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: AppColors.black,
              padding: EdgeInsets.fromLTRB(24.w, 5.h, 24.w, 40.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    'Login to your\nAccount',
                    style: myTextStyle.font_22w700.copyWith(
                      color: Colors.white,
                      fontSize: 28.sp,
                    ),
                  ),
                  8.h.verticalSpace,
                  // Subtitle
                  Text(
                    'Start Your Journey With Us.',
                    style: GoogleFonts.unbounded(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                      color: AppColors.orangeEA6230,
                    ),
                  ),
                ],
              ),
            ),

            // Content Section - White Background
            Expanded(
              child: Container(
                color: Colors.white,
                padding: LayoutConstants.defaultPadding,
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      26.h.verticalSpace,
                      CustomFormField(
                        labelText: "Email",
                        controller: _emailController,
                        textInputType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validatorFunction: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email is required';
                          }
                          if (!value.isEmailValid) {
                            return 'Invalid email address';
                          }
                          return null;
                        },
                      ),
                      15.h.verticalSpace,
                      CustomFormField(
                        labelText: "Password",
                        controller: _passwordController,
                        isPassword: true,
                        togglePasswordVisibility: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                        obscureText: _isPasswordVisible,
                        validatorFunction: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password is required';
                          }
                          return null;
                        },
                      ),

                      26.h.verticalSpace,

                      // Options Row - Remember Me and Forgot Password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Remember Me Checkbox
                          CustomCheckbox(
                            value: _rememberMe,
                            onChanged: (value) {
                              setState(() {
                                _rememberMe = value ?? false;
                              });
                            },
                            label: 'Remember me',
                          ),

                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity.compact,
                            ),
                            child: Text(
                              'Forgot password?',
                              style: myTextStyle.font_14w500.copyWith(
                                color: AppColors.redF14336,
                              ),
                            ),
                          ),
                        ],
                      ),

                      36.h.verticalSpace,
                      // Login Button with loading state
                      Obx(
                        () => MainButton(
                          buttonText: 'Login',
                          onPressed:
                              authController.isLoading.value ? null : _login,
                          isLoading: authController.isLoading.value,
                        ),
                      ),
                      const Spacer(),

                      // Sign Up Prompt
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account? ",
                            style: myTextStyle.font_14w500.copyWith(
                              color: AppColors.greyCBCBCB,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              'Sign Up',
                              style: myTextStyle.font_14w600.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
