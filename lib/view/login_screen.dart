import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final userController = TextEditingController();
  final passController = TextEditingController();

  bool isLoading = false;
  bool obscure = true;

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    String username = userController.text.trim();
    String password = passController.text.trim();

    if (username == "admin" && password == "123456") {
      SharedPreferences pref = await SharedPreferences.getInstance();

      await pref.setBool("isLogin", true);

      if (!mounted) return;

      Navigator.pushReplacementNamed(context, "/employee");
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Invalid Credentials")));
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Center(
            child: Form(
              key: _formKey,

              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Image.asset("images/employee_login.webp",height: 250,),

                    const SizedBox(height: 20),

                    const Text(
                      "Employee Login",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),

                    TextFormField(
                      controller: userController,

                      decoration: const InputDecoration(
                        labelText: "Username",
                        border: OutlineInputBorder(),
                      ),

                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return "Enter username";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: passController,

                      obscureText: obscure,

                      decoration: InputDecoration(
                        labelText: "Password",

                        border: const OutlineInputBorder(),

                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscure = !obscure;
                            });
                          },

                          icon: Icon(
                            obscure ? Icons.visibility : Icons.visibility_off,
                          ),
                        ),
                      ),

                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return "Enter password";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 30),

                    SizedBox(

                      width: double.infinity,

                      height: 58,

                      child:

                      ElevatedButton.icon(

                        style:

                        ElevatedButton.styleFrom(

                          backgroundColor:

                          Theme.of(context)
                              .colorScheme
                              .primary,

                          foregroundColor:
                          Colors.white,

                          elevation: 6,

                          shadowColor:

                          Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(
                            0.30,
                          ),

                          shape:

                          RoundedRectangleBorder(

                            borderRadius:
                            BorderRadius.circular(
                              16,
                            ),

                          ),

                        ),

                        onPressed:
                        isLoading
                            ? null
                            : login,

                        icon:

                        isLoading

                            ? const SizedBox(

                          height:20,

                          width:20,

                          child:

                          CircularProgressIndicator(

                            strokeWidth:2,

                            color:
                            Colors.white,

                          ),

                        )

                            : const Icon(
                          Icons.login,
                        ),

                        label:

                        Text(

                          isLoading
                              ? "Signing In..."
                              : "LOGIN",

                          style:

                          const TextStyle(

                            fontSize:16,

                            fontWeight:
                            FontWeight.bold,

                            letterSpacing:
                            1,

                          ),

                        ),

                      ),

                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
