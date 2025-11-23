import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:practisemakeperfect/core/utils/app_logger.dart';

class AppClient extends GetxService{
  final secureStorge=FlutterSecureStorage();

  Future<dynamic> postRequest({required String url,required Map<String,dynamic> body ,bool requiredToken=false})async{
    try{
      var headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
    };

    if(requiredToken){
    final String? token= await secureStorge.read(key: 'token'); 
     headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
      'Authorization':'Bearer $token',
    };
    if(token==null){
      Get.snackbar('Error', 'User not logged in',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
    }
    }
         AppLogger.apiRequest('POST', endpoint: url,data: body);
         final response=await http.post(
           Uri.parse(url),
           headers:headers,
           body:jsonEncode(body),
         );
         AppLogger.apiResponse(response.statusCode, endpoint: url,data: response.body);
         
if(response.statusCode >= 200 && response.statusCode < 300){
   final data=jsonDecode(response.body);
  return data;
}else{
  return response;
}
    }catch(e){
      Get.snackbar('Error', e.toString(),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
      
    }
  }

  Future<dynamic> getRequest({required String url,bool requiredToken=false})async{
    try{
      var headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
    };

    if(requiredToken){
    final String? token= await secureStorge.read(key: 'token'); 
     headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
      'Authorization':'Bearer $token',
    };
    if(token==null){
      Get.snackbar('Error', 'User not logged in',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
    }
    }
         final response=await http.get(
           Uri.parse(url),
           headers:headers,
         );
         AppLogger.apiResponse(response.statusCode, endpoint: url,data: response.body);
      if(response.statusCode >= 200 && response.statusCode < 300){
        final data=jsonDecode(response.body);
        return data;
      }else{
        return response;
      }
    }catch(e){
      Get.snackbar('Error', e.toString(),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
      
    }
    
  }

  Future<dynamic> putRequest({required String url,required Map<String,dynamic> body,bool requiredToken=false})async{
    try{
      var headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
    };

    if(requiredToken){
    final String? token= await secureStorge.read(key: 'token'); 
     headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
      'Authorization':'Bearer $token',
    };
    if(token==null){
      Get.snackbar('Error', 'User not logged in',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
    }
    }
         final response=await http.put(
           Uri.parse(url),
           headers:headers,
           body:jsonEncode(body),
         );
         AppLogger.apiResponse(response.statusCode, endpoint: url,data: response.body);
      if(response.statusCode >= 200 && response.statusCode < 300){
        final data=jsonDecode(response.body);
        return data;
      }else{
        return response;
      }
    }catch(e){
      Get.snackbar('Error', e.toString(),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
      
    }
    
  }

 
  Future<dynamic> deleteRequest({required String url ,bool requiredToken=false})async{
    try{
      var headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
    };

    if(requiredToken){
    final String? token= await secureStorge.read(key: 'token'); 
     headers={
      'Content-Type':'application/json',
      'Accept':'application/json',
      'Authorization':'Bearer $token',
    };
    if(token==null){
      Get.snackbar('Error', 'User not logged in',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
    }
    }
         final response=await http.delete(
           Uri.parse(url),
           headers:headers,
         );
if(response.statusCode >= 200 && response.statusCode < 300){
   final data=jsonDecode(response.body);
  return data;
}else{
  return response;
}

         
    }catch(e){
      Get.snackbar('Error', e.toString(),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
      
    }
    
  }
}


