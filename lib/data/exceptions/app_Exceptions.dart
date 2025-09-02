//
// class AppExceptions implements Exception{
//
//   final _message;
//   final _prefix;
//
//   AppExceptions([this._message,this._prefix]);
//
//   String toString(){
//     return "$_message$_prefix";
//   }
//
//
// }
//
// class InternetException extends AppExceptions
// {
//
//   InternetException([String ?message]) :super (message,"No internet");
//
// }
//
// class RequestTimeOut extends AppExceptions
// {
//
//   RequestTimeOut([String ?message]) :super (message,"Request Time Out");
//
// }
//
// class ServerException extends AppExceptions
// {
//
//   ServerException([String ?message]) :super (message,"Internal Server Error");
//
// }
//
// class InvalidUrlException extends AppExceptions
// {
//
//   InvalidUrlException([String ?message]) :super (message,"Invalid Url");
//
// }
//
// class FetchDataException extends AppExceptions
// {
//
//   FetchDataException([String ?message]) :super (message,"");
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
// // class AppExceptions implements Exception {
// //   final String? _message;
// //   final String? _prefix;
// //
// //   AppExceptions([this._message, this._prefix]);
// //
// //   @override
// //   String toString() {
// //     return "$_prefix: $_message";
// //   }
// // }
// //
// // // 🔌 No internet connection (e.g., WiFi turned off)
// // class InternetException extends AppExceptions {
// //   InternetException([String? message]) : super(message, "No Internet");
// // }
// //
// // // 🕒 Request took too long to respond
// // class RequestTimeOut extends AppExceptions {
// //   RequestTimeOut([String? message]) : super(message, "Request Timeout");
// // }
// //
// // // 🖥️ Server error (status code: 500)
// // class ServerException extends AppExceptions {
// //   ServerException([String? message]) : super(message, "Internal Server Error");
// // }
// //
// // // 🔗 Invalid or malformed URL (status code: 400)
// // class InvalidUrlException extends AppExceptions {
// //   InvalidUrlException([String? message]) : super(message, "Invalid URL");
// // }
// //
// // // ❓ General fetch error (fallback if no specific case is matched)
// // class FetchDataException extends AppExceptions {
// //   FetchDataException([String? message]) : super(message, "Data Fetch Failed");
// // }
// //
// // // 🔐 Unauthorized access (status code: 401)
// // class UnauthorisedException extends AppExceptions {
// //   UnauthorisedException([String? message]) : super(message, "Unauthorized");
// // }
// //
// // // 🚫 Forbidden request (status code: 403)
// // class ForbiddenException extends AppExceptions {
// //   ForbiddenException([String? message]) : super(message, "Forbidden");
// // }
// //
// // // 🔍 Resource not found (status code: 404)
// // class NotFoundException extends AppExceptions {
// //   NotFoundException([String? message]) : super(message, "Not Found");
// // }
// //
// // // 🛠️ Server is down or unavailable (status code: 503)
// // class ServiceUnavailableException extends AppExceptions {
// //   ServiceUnavailableException([String? message])
// //       : super(message, "Service Unavailable");
// // }
