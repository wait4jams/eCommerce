import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/constant/app_routes.dart';
import 'bloc/userbloc/user_bloc.dart';
import 'bloc/userbloc/user_event.dart';
import 'bloc/userbloc/user_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool obscureText = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String email = "";
  String password = "";
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = false;
  bool isLogin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 20),
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.orange, Colors.red]),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      "Welcome back",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              child: SingleChildScrollView(
                child: Container(
                  margin: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.3,
                  ),
                  height: MediaQuery.of(context).size.height * 0.7,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 50),
                        Material(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 3,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              children: [
                                myTextField(
                                  hintText: "Email",
                                  controller: emailController,
                                ),
                                Divider(thickness: 1, color: Colors.grey),
                                myTextField(
                                  obscureText: true,
                                  hintText: "Password",
                                  controller: passwordController,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 25),
                        Text(
                          "Forgot Password?",
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        SizedBox(height: 25),
                        BlocConsumer<UserBloc, UserState>(
                          listenWhen: (ps,cs){
                            return isLogin;
                          },
                          buildWhen: (ps,cs){
                            return isLogin;
                          },
                          builder: (context, state) {
                            return myButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  isLogin=true;
                                  context.read<UserBloc>().add(
                                    UserLoginEvent(
                                      email: emailController.text,
                                      password: passwordController.text,
                                    ),
                                  );
                                }
                              },
                              color: Colors.orangeAccent,
                              text: isLoading ? "Loading..." : "Login",
                              size: Size(250, 50),
                            );
                          },
                          listener: (context, state) {
                            if (state is UserLoadingState) {
                              isLoading = true;
                            }
                            if (state is UserSuccessState) {
                              isLoading = false;
                              Navigator.pushReplacementNamed(
                                context,
                                AppRoutes.Dashboard,
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Login Success"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                            if (state is UserErrorState) {
                              isLoading = false;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.errMessage),backgroundColor: Colors.red,),
                              );
                            }
                          },
                        ),
                        SizedBox(height: 40),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.SignUpScreen,
                            );
                          },
                          child: Text(
                            "Don't have an account?Sign Up",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ),
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            myButton(
                              onPressed: () {},
                              color: Colors.blueAccent,
                              text: "Facebook",
                              size: Size(130, 45),
                            ),
                            myButton(
                              onPressed: () {},
                              color: Colors.black87,
                              text: "Github",
                              size: Size(130, 45),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget myTextField({
    bool obscureText = false,
    required String hintText,
    required TextEditingController controller,
  }) {
    return TextFormField(
      obscureText: obscureText,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget myButton({
    required Color color,
    required String text,
    required Size size,
    required Function() onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
        minimumSize: size,
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }
}
