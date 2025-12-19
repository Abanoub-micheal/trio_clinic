import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import 'package:trio_clinic/core/widgets/custom_text_form_field.dart';
import 'package:trio_clinic/features/Auth/log_in/controller/log_in_controller.dart';
import 'package:trio_clinic/features/Auth/log_in/widgets/icon_with_text_item.dart';
import 'package:trio_clinic/features/main_layout/main_layout_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/validation.dart';
import '../../../gen/assets.gen.dart';
import '../register/register_screen.dart';

class LogInScreen extends StatelessWidget {
  static const String routeName = 'login';

  const LogInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LogInController>(
      create: (context) => LogInController(),
      child: Consumer<LogInController>(
        builder: (context, controller, child) {
          return  Scaffold(
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.w26),
              child: SingleChildScrollView(
                child: Form(
                  key: controller.myKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppSizes.h50),
                      Text("Go ahead & set up your account", style: Theme.of(context).textTheme.titleLarge),
                      SizedBox(height: AppSizes.h15),
                      Text(
                        "Welcome back! Please sign in to manage your account.",
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      SizedBox(height: AppSizes.h30),

                      CustomTextFormField(
                        obscureText: false,
                        title: "Email",
                        controller:controller. emailController,
                        hintText: "user@mail.com",
                        validator: (text) {
                          if(text==null||text.trim().isEmpty){
                            return "Email is required";
                          }
                          if(!isValidEmailStrict(text)){

                            return "Please enter a valid email";
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: AppSizes.h30),
                      CustomTextFormField(
                        obscureText: true,
                        title: "Passwords",
                        controller: controller.passwordController,
                        hintText: "***********",
                        validator: (text) {
                          if(text==null||text.trim().isEmpty){
                            return "password is required";
                          }
                          if(text.length <6){

                            return "Password must be at least 6 characters";
                          }
                          return null;
                        }
                      ),
                      SizedBox(height: AppSizes.h20),
                      Align(
                        alignment: Alignment.topRight,
                        child: TextButton(
                          onPressed: () {
                            ///todo forget password
                          },
                          child: Text(
                            "Forgot password?",
                            style: TextStyle(decoration: TextDecoration.underline, color: AppColors.blackColorLight),
                          ),
                        ),
                      ),
                      SizedBox(height: AppSizes.h20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.r10)),
                          backgroundColor: AppColors.primaryLight,
                          minimumSize: Size(double.infinity, AppSizes.h45),
                        ),
                        onPressed: () {
                          if(controller.myKey.currentState?.validate()??false){
                            Navigator.pushReplacementNamed(context, MainLayoutScreen.routeName);

                          /// todo login with email and password
                            ///todo if success  Navigation to home screen
                            ///todo if failed  alert dialog
                          }
                        },
                        child: Text("Login", style: Theme.of(context).textTheme.displayMedium),
                      ),
                      SizedBox(height: AppSizes.h45),
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text('Or Continue with', style: TextStyle(color: Colors.grey)),
                          ),
                          Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                        ],
                      ),
                      SizedBox(height: AppSizes.h45),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                /// todo login with google
                              },
                              child: IconWithTextItem(imagePath: Assets.images.googleIcon, text: "Google"),
                            ),
                          ),
                          SizedBox(width: AppSizes.w16),
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                /// todo login with facebook
                              },
                              child: IconWithTextItem(imagePath: Assets.images.facebookIcon, text: "Facebook"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.h20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don’t have an account?", style: Theme.of(context).textTheme.headlineSmall),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, RegisterScreen.routeName);
                            },
                            child: Text(
                              "  Register",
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
