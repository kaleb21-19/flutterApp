import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:practisemakeperfect/config/app_config.dart';
import 'package:practisemakeperfect/features/auth/models/user_models.dart';
import 'package:practisemakeperfect/features/auth/services/auth_service.dart';
import 'package:practisemakeperfect/features/auth/pages/login_page.dart';
import 'package:practisemakeperfect/core/utils/api_states.dart';
import 'package:practisemakeperfect/core/utils/app_logger.dart';
import 'package:practisemakeperfect/utils/home.dart';

class AuthController extends GetxController {
    
  final name=TextEditingController().obs;
  final email=TextEditingController().obs;
  final phone=TextEditingController().obs;
  final password=TextEditingController().obs;
  final confirmPassword=TextEditingController().obs;
  final isLoading= false.obs;

   final secureStorge=FlutterSecureStorage();
   
  final AuthService authService=Get.put(AuthService());

  Rx<ApiStates<dynamic>> userState=ApiStates(status: Status.idle).obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }
  
  Future<void> register()async{

   

    try{
    
      isLoading.value=true;
   
      final data={
 'name':name.value.text,
        'email':email.value.text,
        'phone':phone.value.text,
        'password':password.value.text,
        'password_confirmation':confirmPassword.value.text,
      };
    
      
print('-------------data----$data');
      final response=await http.post( 
        Uri.parse('https://api.merispare.com/api/v1/auth/register'),
     
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body:jsonEncode(data),
       
      );

      print('-------------response----$response');
         

   
    }catch(e){
     print('-------------error----$e');
     
    }
    finally{
      isLoading.value=false;
    }
    
  }

  Future<void> login() async {
   try{
    print('-------------loogin-----------}');
    final body={
      'email':email.value.text,
      'password':password.value.text,
    };
    print('-------------body----$body');
    print('-------------baseUrl----${AppConfig.baseUrl}');
    print('-------------loginUrl----${AppConfig.loginUrl}');
    isLoading.value=true;
    final response=await http.post(
      Uri.parse('https://api.merispare.com/api/v1/auth/login'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',

      },
      body:jsonEncode(body),
    );
    print('-------------body----$body');

    print('-------------response----$response');

      
      
  
      
    
   }catch(e){
    print('-------------error----$e');
    
   }
}}