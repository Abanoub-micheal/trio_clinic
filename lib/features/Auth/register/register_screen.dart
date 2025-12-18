import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trio_clinic/features/Auth/register/controller/register_controller.dart';
import '../../../core/app_sizes/app_sizes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/validation.dart';
import '../../../core/widgets/custom_text_form_field.dart';


class RegisterScreen extends StatelessWidget {
  static const String routeName = 'register';

  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<RegisterController>(
      create: (context) => RegisterController(),
      child: Consumer<RegisterController>(
        builder: (context, controller, child) {
          return Scaffold(
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.w26),
              child: SingleChildScrollView(
                child: Form(
                  key: controller.myKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppSizes.h50),
                      Text("Create your account", style: Theme.of(context).textTheme.titleLarge),
                      SizedBox(height: AppSizes.h15),
                      Text(
                        "Sign up to manage your account effortlessly.",
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      SizedBox(height: AppSizes.h30),

                      CustomTextFormField(
                        obscureText: false,
                        title: "Full Name",
                        controller: controller.fullNameController,
                        hintText: "user",
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return "Full Name is required";
                          }
                          if (text.length<5) {
                            return "Full Name must be at least 5 characters";
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        obscureText: false,
                        title: "Email",
                        controller: controller.emailController,
                        hintText: "user@mail.com",
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return "Email is required";
                          }
                          if (!isValidEmailStrict(text)) {
                            return "Please enter a valid email";
                          }

                          return null;
                        },
                      ),
                      CustomTextFormField(
                        keyboardType: TextInputType.phone,
                        obscureText: false,
                        title: "Phone Number",
                        controller: controller.phoneNumberController,
                        hintText: "01234567890",
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return "Phone Number is required";
                          }
                          if (text.length < 11) {
                            return "phone number not valid";
                          }

                          return null;
                        },
                      ),
                      CustomTextFormField(
                        obscureText: true,
                        title: "Password",
                        controller: controller.passwordController,
                        hintText: "***********",
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return "Password is required";
                          }
                          if (text.length < 6) {
                            return "Please enter a valid Password";
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: AppSizes.h30),
                      CustomTextFormField(
                        obscureText: true,
                        title: "Confirm Password",
                        controller: controller.confirmPasswordController,
                        hintText: "***********",
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return " this Field is required";
                          }
                          if (text != controller.passwordController.text) {
                            return "Password not matching";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: AppSizes.h48),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.r10)),
                          backgroundColor: AppColors.primaryLight,
                          minimumSize: Size(double.infinity, AppSizes.h45),
                        ),
                        onPressed: () {
                          if (controller.myKey.currentState?.validate() ?? false) {
                            /// todo register with email and password
                            ///todo if success  Navigation to home screen
                            ///todo if failed  alert dialog
                          }
                        },
                        child: Text("Register", style: Theme.of(context).textTheme.displayMedium),
                      ),
                      SizedBox(height: AppSizes.h30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Already have an account?", style: Theme.of(context).textTheme.headlineSmall),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              "  Login",
                              style: Theme.of(
                                context,
                              ).textTheme.headlineSmall!.copyWith(color: Theme.of(context).primaryColor),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.h30),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
