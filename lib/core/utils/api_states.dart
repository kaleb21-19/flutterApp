
enum Status{
  idle, loading, success, error, empty
}

class ApiStates<T>{
 final Status status;
 final T? data;
 final String? message;

  ApiStates({required this.status, this.data, this.message});
  
}
