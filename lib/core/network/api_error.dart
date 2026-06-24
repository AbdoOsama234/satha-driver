/// هنا انا بستقبل اي ايرور جاي من ال api
class ApiError{

  final String message;
  final int? statusCode;

  ApiError({required this.message,this.statusCode});


  @override
  String toString(){
    return '$message';
  }
}