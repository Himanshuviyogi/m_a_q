import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:m_a_q/utils/utility.dart';

import '../utils/common.dart';
import '../utils/customInterceptor.dart';

class RestClient {
  late Dio _dio;

  Common common = Common();

  // static String baseURL = 'http://codetentacles-006-site5.htempurl.com/api/';
  //static String baseURL = 'http://43.231.127.206/backend/';
  static String baseURL = 'http://codetentacles-006-site6.htempurl.com/api/';
  //static String baseURL = 'https://test.trendonrent.com/backend/api/';

  RestClient() {
    var options = BaseOptions(
      baseUrl: baseURL,
      headers: {
        'Content-Type': 'application/json',
      // 'tokenId': Common.bearerToken,
       //'tokenId': "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6InVzZXJAZXhhbXBsZS5jb20iLCJuYmYiOjE2OTUzNzY0NDYsImV4cCI6MTY5NTk4MTI0NiwiaWF0IjoxNjk1Mzc2NDQ2fQ.FRkv6F5pMv42FQBb-iFlanr69ypGS0upjv4pj8cJgJU",
       // 'tokenId': "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6ImFkbWluQGV4YW1wbGUuY29tIiwibmJmIjoxNjkyNjI0OTAzLCJleHAiOjE2OTMyMjk3MDMsImlhdCI6MTY5MjYyNDkwM30.9ZuCUyJHt7sSiZUwBVzW7Hkq-NMf1LzVFM6aUYlZ-_o",
        // Add more headers if needed
      },
      connectTimeout: 50000,
    );
    print("Options ${options.baseUrl} ${options.headers}");
    _dio = Dio(options);
    _dio.interceptors.add(CustomInterceptors());
  }

  Future<Response<dynamic>> get({
    required String path,
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async{
    final connectivityResult = await Connectivity().checkConnectivity();

    final requestOptions = RequestOptions(
      path: path,
      queryParameters: data,
      headers: headers, // Set the headers in the RequestOptions
    );
    if (connectivityResult == ConnectivityResult.none) {
      throw Exception('No network connection');
    }
    return _dio
        .get(
      requestOptions.path,
      queryParameters: requestOptions.queryParameters,
    )
        .then((value) {
      // Handle the successful response

      return value;
    }).catchError((error) {
      // Handle the error
      // print(error);
      // throw _handleError(error);
      if (error is DioError) {
        if (error.type == DioErrorType.connectTimeout ||
            error.type == DioErrorType.receiveTimeout ||
            error.type == DioErrorType.sendTimeout) {
          // Handle timeout error
          print('Connection Timeout');
          throw TimeoutException('Connection Timeout');
        }
        else if (error.response?.statusCode == 503) {
          print('Service unavailable');
          // throw _handleError(error);
          Common.serviceUnavailable =
              "Apologies for the inconvenience, servers are currently down! Please try again after some time";
          throw _handleError(error);
        } else if (error.response != null) {
          // Handle other DioError responses
          print('DioError: ${error.response!.data}');
          throw _handleError(error);
        } else if (error.error is SocketException) {
          // Fluttertoast.showToast(
          //   msg: "PPlease make sure you are connected to network",
          //   toastLength: Toast.LENGTH_SHORT,
          //   gravity: ToastGravity.CENTER,
          //   timeInSecForIosWeb: 1,
          //   backgroundColor: Colors.red,
          //   textColor: Colors.white,
          //   fontSize: 16.0,
          // );
        } else if (error.response != null) {
          // Handle other DioError responses
          print('DioErrorrrr: ${error.response!.data}');
          // Fluttertoast.showToast(
          //   msg: error.response!.data,
          //   toastLength: Toast.LENGTH_SHORT,
          //   gravity: ToastGravity.SNACKBAR,
          //   timeInSecForIosWeb: 1,
          //   backgroundColor: Colors.red,
          //   textColor: Colors.white,
          //   fontSize: 16.0,
          // );
          throw _handleError(error);
        }
      } else {
        // Handle other types of errors
        print('Error: $error');
        throw _handleError(error);
      }
    });
  }

  Future<Response<dynamic>> postImage({
    required String path,
    FormData? data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) {
    return _dio
        .post(path, data: data, queryParameters: queryParameters)
        .then((value) => value);
  }

  Future<Response<dynamic>> post({
    required String path,
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async{
    final connectivityResult = await Connectivity().checkConnectivity();
    final requestOptions = RequestOptions(
      path: path,
      queryParameters: data,
      headers: headers, // Set the headers in the RequestOptions
    );
    if (connectivityResult == ConnectivityResult.none) {
      throw Exception('No network connection');
    }
    return _dio
        .post(requestOptions.path,
        queryParameters: requestOptions.queryParameters, data: data)
        .then((value) {
      return value;
    }).catchError((error) {
      // Handle the error
      // print(error);
      // throw _handleError(error);
      if (error is DioError) {
       // print('DioErrorr: ${error.response!.data}');
        Utility.CurrentStatusCode = error.response?.statusCode ?? 0;
        print(Utility.CurrentStatusCode);

        if (error.type == DioErrorType.connectTimeout ||
            error.type == DioErrorType.receiveTimeout ||
            error.type == DioErrorType.sendTimeout) {
          // Handle timeout error
          print('Connection Timeout');
          throw TimeoutException('Connection Timeout');
        }

        else if (error.response?.statusCode == 503) {
          print('Service unavailable');
          // throw _handleError(error);
          Common.serviceUnavailable =
              "Apologies for the inconvenience, servers are currently down! Please try again after some time";
          throw _handleError(error);
        } else if (error.response != null) {
          // Handle other DioError responses
          print('DioErrorrrrrr: ${error.response!.data}');

          throw _handleError(error);
        } else if (error.error is SocketException) {
          // Fluttertoast.showToast(
          //   msg: "PPlease make sure you are connected to network",
          //   toastLength: Toast.LENGTH_SHORT,
          //   gravity: ToastGravity.CENTER,
          //   timeInSecForIosWeb: 1,
          //   backgroundColor: Colors.red,
          //   textColor: Colors.white,
          //   fontSize: 16.0,
          // );
        } else {
          // Handle other DioErrors
          print('DioError: $error');
          throw Exception('DioError: $error');
        }
      } else {
        // Handle other types of errors
        print('Error: $error');
        throw _handleError(error);
      }
    });
  }

  String _handleError(dynamic error) {
    if (error is DioError) {
      if (error.response != null) {
        // The request was made and the server responded with a non-success status code
        final statusCode = error.response!.statusCode;
        final errorMessage = error.response!.data["message"].toString();
        print("Error Message ${errorMessage}");
        if (errorMessage == null) {
          print("Error message : ${error.response!.statusMessage}");
          return '${error.response!.statusMessage}';
        } else if (error.response?.statusCode == 408) {
          common.logoutUserr();
          return 'Session Expired';
        }

        return '${error.response!.data['message']}';
      } else {
        // Something went wrong during the request
        return 'Request failed: ${error.message}';
      }
    } else {
      // Handle other types of errors
      return 'An error occurred: ${error.response!.statusCode}';
    }
  }
}
