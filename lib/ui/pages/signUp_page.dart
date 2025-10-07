import 'package:ecomm_395/ui/pages/bloc/userbloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/userbloc/user_bloc.dart';
import 'bloc/userbloc/user_event.dart';
import 'signUp_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool obscureText = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = false;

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
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      "Welcome to Sign Up",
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
                    top: MediaQuery.of(context).size.height * 0.25,
                  ),
                  height: MediaQuery.of(context).size.height * 0.75,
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
                        SizedBox(height: 40),
                        Material(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 4,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              children: [
                                myTextField(
                                  hintText: "Name",
                                  controller: nameController,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Colors.grey.withOpacity(0.5),
                                ),
                                myTextField(
                                  hintText: "Email",
                                  controller: emailController,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Colors.grey.withOpacity(0.5),
                                ),
                                myTextField(
                                  obscureText: true,
                                  hintText: "Password",
                                  controller: passwordController,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Colors.grey.withOpacity(0.5),
                                ),
                                myTextField(
                                  hintText: "Mobile No",
                                  controller: mobileController,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        BlocConsumer<UserBloc, UserState>(
                          builder: (context, state) {
                            return myButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  context.read<UserBloc>().add(
                                    UserRegisterEvent(
                                      mobileNo: mobileController.text,
                                      name: nameController.text,
                                      email: emailController.text,
                                      password: passwordController.text,
                                    ),
                                  );
                                }
                              },
                              color: Colors.orangeAccent,
                              text: isLoading ? "Loading..." : "Sign Up",
                              size: Size(250, 50),
                            );
                          },
                          listener: (_, state) {
                            if (state is UserLoadingState) {
                              isLoading = true;
                            } else if (state is UserSuccessState) {
                              isLoading = false;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("User Created Successfully"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              Navigator.pop(context);
                            }
                            if (state is UserErrorState) {
                              isLoading = false;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(state.errMessage),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                        ),
                        SizedBox(height: 25),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Already have an account?Login",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ),
                        SizedBox(height: 20),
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
