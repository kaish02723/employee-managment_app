import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'view/login_screen.dart';
import 'view/employee_list_screen.dart';
import 'viewmodel/employee_viewmodel.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences pref = await SharedPreferences.getInstance();
  bool isLogin = pref.getBool("isLogin") ?? false;

  runApp(MyApp(isLogin: isLogin,),);
}





class MyApp extends StatelessWidget {
  final bool isLogin;
  const MyApp({
    super.key,
    required this.isLogin,
  });

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(create: (_) => EmployeeViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Employee Management",
          theme:
          ThemeData(

            useMaterial3:true,

            inputDecorationTheme:
            InputDecorationTheme(

              border:
              OutlineInputBorder(

                borderRadius:
                BorderRadius.circular(
                  15,
                ),

              ),

            ),

            elevatedButtonTheme:

            ElevatedButtonThemeData(

              style:
              ElevatedButton.styleFrom(

                minimumSize:
                const Size(
                  double.infinity,
                  55,
                ),

                shape:

                RoundedRectangleBorder(

                  borderRadius:
                  BorderRadius.circular(
                    15,
                  ),

                ),

              ),

            ),

          ),
        darkTheme: ThemeData.dark(),
        themeMode: ThemeMode.system,
        initialRoute:
        isLogin ? "/employee" : "/login",
        routes: {
          "/login":(_)=>const LoginScreen(),
          "/employee":(_)=>const EmployeeListScreen(),
        },
      ),
    );
  }
}