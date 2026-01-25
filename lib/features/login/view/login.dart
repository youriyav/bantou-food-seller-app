import 'package:innov/core/constants/color.dart';
import 'package:innov/core/constants/constant_app.dart' show app_name;
import 'package:innov/features/login/controller/login_controller.dart';
import 'package:innov/provider/auth.provider.dart';
import 'package:innov/shared/api/api.service.dart';
import 'package:innov/shared/components/primary_button.dart';
import 'package:innov/shared/components/secondary_button.dart';
import 'package:innov/shared/components/space.dart';
import 'package:innov/shared/components/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import 'package:go_router/go_router.dart';

import 'package:provider/provider.dart';

const Color _kAppColor = Color(0xFFFDDE6F);
const double _kSize = 100;


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<Login> {
  final loginController=LoginController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isError=false;
  bool _isPasswordVisible = false;

  @override
  bool get mounted {
    return super.mounted;
  }

  Future<void> getUserProfil(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    try{
      await auth.getProfil(context);
    } catch (_) {
      rethrow;
    }
  }
  Future<void> login(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    setState(() {
      isError=false;
    });
    await loginController.login(
        emailController.text ,
        passwordController.text,
        context
    ) ;
    if (!context.mounted) return;
    if (auth.isAuthenticated) {
      //si l'utilisateur est connecté
      // on recupère son profil maintenant
      try{
        await getUserProfil(context);
        context.go('/dashboard');
      }catch (e) {
        print(e.toString());
      }
    } else if (auth.errorMessage != null) {
      // Show error snackbar safely
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    emailController.text="toto@gmail.com";
    //emailController.text="admin@admin.com";
    passwordController.text="password123";
    return Scaffold(
        appBar: AppBar(

        ),
        body: SingleChildScrollView(
          child: Center(
            // Center is a layout widget. It takes a single child and positions it
            // in the middle of the parent.
              child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 700,

                  child: Padding(padding: EdgeInsetsGeometry.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child:Container(
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: Colors.white38),
                            child: Padding(padding: EdgeInsetsGeometry.all(10),
                              child: Image.asset("assets/images/logo-bantou-food-clean.png", width: 120, height: 120),),
                          ) ,
                        ),
                        Text.rich(TextSpan(text: "Email"),style: TextStyle(fontSize: 18),),
                        h(5),
                        CustomTextField(placeholder: "",
                          controller: emailController,isEnable: !auth.isLoading,),
                        h(15),
                        Text.rich(TextSpan(text: "Mot de passe"),style: TextStyle(fontSize: 18),),
                        h(5),
                        CustomTextField(placeholder: "",
                          controller: passwordController,
                          isPassword: _isPasswordVisible,
                          isEnable: !auth.isLoading,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: primary,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                        ),


                        ),
                        h(15),
                        Text.rich(TextSpan(
                            text: auth.errorMessage,),
                          style: TextStyle(fontSize: 18,color: Colors.red,),),

                        h(5),
                        PrimaryButton(text: "Se connecter",
                          onPressed: () {
                            this.login(context);
                          },
                          isLoading: auth.isLoading,
                          loader: LoadingAnimationWidget.waveDots(
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                      ],
                    ),
                  )
              )

          ),
        )
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
