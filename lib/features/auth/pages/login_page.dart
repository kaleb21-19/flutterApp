import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practisemakeperfect/common/text_field.dart';
import 'package:practisemakeperfect/features/auth/controllers/auth_controller.dart';
import 'package:practisemakeperfect/features/auth/pages/sign_up_page.dart';

class LoginPage extends StatelessWidget {
   LoginPage({super.key});
 AuthController controller=Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            TextFieldWidget(controller:controller.email.value , obscureText: false, keyboardType: TextInputType.text, hintText: 'Email', leadingIcon: Icons.email, suffixIcon: null, label: 'Email',),
            SizedBox(height: 12,),
            TextFieldWidget(controller:controller.password.value , obscureText: true, keyboardType: TextInputType.text, hintText: 'Password', leadingIcon: Icons.lock, suffixIcon: null, label: 'Password',),
            ElevatedButton(onPressed: () {
              controller.login();
            }, child: Text('Login')),
            SizedBox(height: 12,),
            TextButton(onPressed: (){
              Get.to(()=>SignUp());
            }, child:Text('Sign Up')),
          ],
        ),
      ),
    );
  }
}