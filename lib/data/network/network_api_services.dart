//
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/foundation.dart';
//
// import 'package:http/http.dart' as http;
//
// import '../dio_Exception.dart';
// import 'base_api_services.dart';
//
//
// class NetworkApiServices extends BaseApiServices{
//
//
//   @override
//   Future<dynamic> getApi(String url)async
//   {
//
//     if(kDebugMode){ // for check api hit
//       print(url);
//     }
//     dynamic responseJson;
//
//    try{
//
//      final response=await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
//
//      responseJson=returnResponse(response);
//
//    }on SocketException{
//      throw InternetException("");
//
//    }on RequestTimeOut{
//      throw RequestTimeOut("");
//
//    }
//
//    return responseJson;
//
//
//   }
//
//
//   @override
//   Future<dynamic> postApi(var data,String url)async
//   {
//
//     if(kDebugMode){
//       print(url);
//       print(data);
//     }
//     dynamic responseJson;
//
//     try{
//
//       final response=await http.post(Uri.parse(url),
//       body: data, //<-if in raw form. if no then simple data
//           headers: {
//             "x-api-key":"reqres-free-v1"
//           }
//       ).timeout(Duration(seconds: 10));
//
//       responseJson=returnResponse(response);
//
//     }on SocketException{
//       throw InternetException("");
//
//     }on RequestTimeOut{
//       throw RequestTimeOut("");
//
//     }
//
//     return responseJson;
//
//
//   }
//
//
//   dynamic returnResponse(http.Response response)
//   {
//
//     switch(response.statusCode){
//
//       case 200:
//         dynamic jsonResponse=jsonDecode(response.body);
//         return jsonResponse;
//
//       case 400:
//         throw InvalidUrlException("");
//
//
//       default:
//         throw FetchDataException("Error while communicating with server ${response.statusCode.toString()}");
//
//
//     }
//
//
//   }
//
//
//
//
//
//
//
// }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// //
// // case 401:
// // // 🔐 Unauthorized (e.g., token expired)
// // throw UnauthorisedException("Unauthorized request.");
// //
// // case 403:
// // // 🚫 Forbidden (access denied)
// // throw ForbiddenException("You don't have permission to access this.");
// //
// // case 404:
// // // 🔍 Not found
// // throw NotFoundException("Resource not found.");
// //
// // case 500:
// // // 🖥️ Internal server error
// // throw ServerException("Internal server error.");
// //
// // case 503:
// // // 🛠️ Server not available
// // throw ServiceUnavailableException("Server unavailable. Try later.");
// //
// // default:
// // // ❓ Unknown status code
// // throw FetchDataException(
// // "Unexpected error occurred: ${response.statusCode}",
// // );