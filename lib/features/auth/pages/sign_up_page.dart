import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practisemakeperfect/common/text_field.dart';
import 'package:practisemakeperfect/features/auth/controllers/auth_controller.dart';
import 'package:practisemakeperfect/features/auth/pages/login_page.dart';
import 'package:practisemakeperfect/core/utils/api_states.dart';
import 'package:practisemakeperfect/core/widget/loading_state.dart';

class SignUp extends StatelessWidget {
   SignUp({super.key});


  @override
  Widget build(BuildContext context) {
    AuthController controller = Get.put(AuthController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final state = controller.userState.value;
        if (state.status == Status.loading) {
          return const CircularProgressIndicator();
        } else if (state.status == Status.empty ) {
          return SizedBox.shrink();
        } else if (state.status == Status.error) {
          
          return SizedBox.shrink();
        } else {
          return Container(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                TextFieldWidget(
                  controller: controller.name.value,
                  obscureText: false,
                  keyboardType: TextInputType.text,
                  hintText: 'Name',
                  leadingIcon: Icons.person,
                  suffixIcon: null,
                  label: 'Name',
                ),
                SizedBox(height: 20,),
                TextFieldWidget(
                  controller: controller.email.value,
                  obscureText: false,
                  keyboardType: TextInputType.text,
                  hintText: 'Email',
                  leadingIcon: Icons.email,
                  suffixIcon: null,
                  label: 'Email',
                ),
                SizedBox(height: 20,),
                TextFieldWidget(
                  controller: controller.password.value,
                  obscureText: true,
                  keyboardType: TextInputType.text,
                  hintText: 'Password',
                  leadingIcon: Icons.lock,
                  suffixIcon: null,
                  label: 'Password',
                ),
                SizedBox(height: 20,),
                TextFieldWidget(
                  controller: controller.confirmPassword.value,
                  obscureText: true,
                  keyboardType: TextInputType.text,
                  hintText: 'Confirm Password',
                  leadingIcon: Icons.lock,
                  suffixIcon: null,
                  label: 'Confirm Password',
                ),
                SizedBox(height: 20,),
                TextFieldWidget(
                  controller: controller.phone.value,
                  obscureText: false,
                  keyboardType: TextInputType.text,
                  hintText: 'Phone',
                  leadingIcon: Icons.phone,
                  suffixIcon: null,
                  label: 'Phone',
                ),
                SizedBox(height: 20,),
                ElevatedButton(
                  onPressed: () {
                   
                        controller.register();
                      
                    }
                  ,
                  child: Text('Sign Up'),
                ),
                SizedBox(height: 12,),
                TextButton(
                  onPressed: () {
                    Get.to(() => LoginPage());
                  },
                  child: Text('login'),
                ),
              ],
            ),
          );
        }
      }),
    );
  }
}