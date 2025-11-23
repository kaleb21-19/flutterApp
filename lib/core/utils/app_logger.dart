import 'package:flutter/foundation.dart';

class AppLogger{

static String prefix='***Kaleb***';

static void info(String message,{String? tag}){
  if(kDebugMode){

    print('$prefix [App Info] ${tag!=null?'[$tag]':''} $message');
  }
}

static void error(String message,{String? tag,dynamic error}){
  if(kDebugMode){
    print('$prefix [App Error] ${tag!=null?'[$tag]':''} $message $error'); 
     if (error != null) print('Error: $error');
  }
}

static void warning(String message,{String? tag}){
  if(kDebugMode){
    print('$prefix [App Warning] ${tag!=null?'[$tag]':''} $message');
  }
}
static void apiRequest(String method,{String? endpoint, Map<String,dynamic>? data}){
  if(kDebugMode){
    print('$prefix [App API Request] $endpoint $method');
    if(data!=null){
      print('Data: $data');
    }
  }
}

static void apiResponse(int statusCode,{String? endpoint, dynamic? data}){
  if(kDebugMode){
    print('$prefix [App API Response] $endpoint $statusCode');
    if(data!=null){
      print('Data: $data');
    }
  }
}}