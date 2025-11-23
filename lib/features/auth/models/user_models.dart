class UserModel{
   final String? id;
   final String name;
   final String email;
   final String phone;
   final String? password;
   final String? confirmPassword;
   final String token;

   UserModel({required this.id,required this.name, required this.email, required this.phone, this.password, this.confirmPassword, required this.token});


factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone_number'] ?? '',
      token: json['token'],
    );
  }
   Map<String,dynamic> toJson(){
    return {
      'name':name,
      'email':email,
      'phone':phone,
      'password':password,
      'confirmPassword':confirmPassword,
      'token':token,
    };
   }

}