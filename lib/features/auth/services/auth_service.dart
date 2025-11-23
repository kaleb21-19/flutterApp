

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:practisemakeperfect/core/service/app_clinet.dart';
import 'package:practisemakeperfect/config/app_config.dart';
import 'package:practisemakeperfect/features/auth/models/user_models.dart';
import 'package:practisemakeperfect/core/utils/app_logger.dart';

class AuthService{
 AppClient appClient=AppClient();
 final secureStorge=FlutterSecureStorage();

  Future<dynamic> register({
     required String name,
     required String email,
     required String phone,
     required String password,
     required String confirmPassword})
     async{
   
      final registerData={
        'name':name,
        'email':email,
        'phone':phone,
        'password':password,
        'password_confirmation':confirmPassword,
      };
       AppLogger.apiRequest('POST', endpoint: AppConfig.registerUrl,data: registerData);
      final response=await appClient.postRequest(
        url: AppConfig.baseUrl+AppConfig.registerUrl,
        body:registerData,
      );
     
      if(response is Map && response['status'] == 'success'){
        final UserModel data=UserModel.fromJson(response['data']['user']); 
        final String token=response['data']['token'];
        await secureStorge.write(key: 'token', value: token);
        AppLogger.info('User registered successfully', tag: 'AuthService');
        print('data..........$data}');

        return response;
      }else{
        return null;
      }
        
      
    
      
  }

  Future<dynamic> login({

     required String email,
     required String password})async{
      final loginData={
        'email':email,
        'password':password,
      };
      AppLogger.apiRequest('POST', endpoint: AppConfig.loginUrl,data: loginData);
      final response=await appClient.postRequest(
        url: AppConfig.baseUrl+AppConfig.loginUrl,
        body:loginData,

      );
      
      if( response is Map && response['status'] == 'success'){
        final UserModel data=UserModel.fromJson(response['data']['user']); 
        final String token=response['data']['token'];
        await secureStorge.write(key: 'token', value: token);
        return response;
      }else{
        return null;
      }
         
      
     
      
    
  }
  

        
        

      

      }
    
      
    
  
  

