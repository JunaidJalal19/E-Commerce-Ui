import 'package:e_commerce/routers/app_route.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/form_validation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../utils/app_spacers.dart';

class LoginScreen extends StatefulWidget {
 const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  final passController = TextEditingController();


  bool _isPassVisible = false;
  bool _isRemember = false;



  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacers.appFrameHorizontalPadding),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteractionIfError,
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SizedBox(height: 20,),

                Text(
                  "Welcome Back!",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Let's get you back to shopping.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),

                SizedBox(height: 36,),

                /// forms ============================================//

                // email textField
                TextFormField(
                  controller: emailController,
                  validator: FormValidation.emailValidation,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.lightGrayColor,
                    hintText: "Email address",
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 16
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(1000)
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 14),
                      child: Icon(Icons.email_outlined, color: AppColors.blackColor, size: 24),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 20,),
                    errorStyle: TextStyle(
                      fontSize: 15,
                      height: 2,
                    ),
                  ),
                ),

                SizedBox(height: 20,),

                // password
                StatefulBuilder(
                  builder: (context, innerState) {
                    return TextFormField(
                      controller: passController,
                      obscureText: !_isPassVisible,
                      validator: (value) {
                        if(value == null || value.trim().isEmpty) {
                          return "Please enter your password";
                        }

                        return null;
                      },
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.lightGrayColor,
                          hintText: "Password",
                          hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 16
                          ),
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(1000)
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 20.0, right: 14),
                            child: Icon(Icons.password, color: AppColors.blackColor, size: 24),
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              _isPassVisible = !_isPassVisible;
                              innerState((){});
                            },
                            splashFactory: NoSplash.splashFactory,
                            highlightColor: Colors.transparent,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 20.0,),
                              child: Icon(_isPassVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: AppColors.blackColor, size: 24,),
                            ),
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 20,),
                          errorStyle: TextStyle(
                            fontSize: 15,
                            height: 2,
                          )
                      ),
                    );
                  }
                ),

                SizedBox(height: 18,),

                //forgot & remember Me
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    StatefulBuilder(
                      builder: (context, innerState) {
                        return GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                            _isRemember = !_isRemember;
                            innerState((){});
                          },
                          child: Row(
                            children: [
                              Container(
                                color: Colors.transparent,
                                child: Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    value: _isRemember,
                                    onChanged: (value) {
                                      _isRemember = value ?? false;
                                      innerState((){});
                                    },
                                    activeColor: AppColors.primaryColor,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity(
                                      horizontal: 0,
                                      vertical: 0
                                    ),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                    splashRadius: 0,
                                  ),
                                ),
                              ),
                              Text("Remember Me",
                                style: TextStyle(
                                    color: AppColors.blackColor,
                                    fontSize: 16,
                                    fontWeight: .w500
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    ),

                    GestureDetector(
                      onTap: (){

                      },
                      behavior: HitTestBehavior.translucent,
                      child: Text("Forgot password?",
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 16,
                          fontWeight: .w600
                        ),
                      ),
                    )
                  ],
                ),

                SizedBox(height: 40,),

                // login btn
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: FilledButton(
                    onPressed: (){
                      if(_formKey.currentState!.validate()) {
                        print("email -> ${emailController.text}");
                        print("password -> ${passController.text}");
                      }
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: AppColors.whiteColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(1000))
                    ),
                    child: Text("Login",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: .w600
                      ),
                    )
                  ),
                ),


                /// social media auth btn ================================//
                SizedBox(height: 50,),

                Align(
                  alignment: .center,
                  child: Text("Or continue with",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16
                    ),
                  ),
                ),


                SizedBox(height: 30,),


                // social auth btn
                Row(
                  mainAxisAlignment: .center,
                  spacing: 30,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.lightGrayColor,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Image.asset("assets/images/google_logo.png"),
                      ),
                    ),

                    CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.lightGrayColor,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Image.asset("assets/images/apple-logo.png"),
                      ),
                    )
                  ],
                ),


                SizedBox(height: 30,),


                // Don't have an account
                Align(
                  alignment: .center,
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        color: AppColors.blackColor,
                        fontSize: 16,
                      ),
                      children: [
                        const TextSpan(text: "Don't have an account? "),
                        TextSpan(
                            text: "Sign Up",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () {
                            Navigator.pushNamed(context, AppRoute.signUpScreen);
                        }
                        ),
                      ],
                    ),
                  ),
                )


                // children: [
                //   const TextSpan(text: "Already have an account? "),
                //   TextSpan(
                //       text: "Login",
                //       style: TextStyle(
                //         color: AppColors.primaryColor,
                //         fontWeight: FontWeight.w600,
                //       ),
                //       recognizer: TapGestureRecognizer()..onTap = () {
                //
                //       }
                //   ),
                // ],



              ],
            ),
          ),
        )
      ),
    );
  }
}

