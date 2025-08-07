import 'dart:io';

import 'package:dio/dio.dart';
import 'package:getx_clean_architecture/core/api/api_url.dart';
import 'package:getx_clean_architecture/core/api/network_response.dart';
import 'package:getx_clean_architecture/core/api/server_settings.dart';
import 'package:getx_clean_architecture/core/app_constants.dart';
import 'api_exception.dart';

class ApiHelper {
  final Dio _dio;
  ApiHelper(this._dio);
  Duration timeOutDuration = const Duration(seconds: 30);

  Future<BaseNetworkResponse> execute({
    required Method method,
    required String url,
    bool? headerWithAuth,
    bool? isMultipart,
    bool isQueryParameter = false,
    bool urlEncodedPostReq = false,
    dynamic data,
  }) async {
    try {
      Response? response;

      final options = Options(
        followRedirects: false,
        validateStatus: (status) => true,
        headers: getApiHeaders(
          method: method,
          isMultipart: isMultipart,
          urlEncodedPostReq: urlEncodedPostReq,
          headerWithAuth: headerWithAuth,
        ),
      );
      final requestUrl = '${ApiUrl.baseUrl}$url';
      final queryParameters = isQueryParameter ? data : null;
      final bodyData = isQueryParameter ? null : data;

      switch (method) {
        case Method.get:
          response = await _dio.get(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
        case Method.post:
          response = await _dio
              .post(requestUrl,
                  data: bodyData,
                  queryParameters: queryParameters,
                  options: options)
              .timeout(timeOutDuration);
          break;
        case Method.put:
          response = await _dio.put(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
        case Method.patch:
          response = await _dio.patch(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
        case Method.delete:
          response = await _dio.delete(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
      }

      return _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on DioException catch (e) {
      return _returnResponse(e.response!);
    }
  }

  BaseNetworkResponse _returnResponse(Response response) {
    switch (response.statusCode) {
      case 200:
        return BaseNetworkResponse.fromJson(response.data);
      case 201:
        return BaseNetworkResponse.fromJson(response.data);
      case 400:
        throw BadRequestException(response.data["message"].toString());
      case 401:
        throw UnauthorizedException(response.data["message"].toString());
      case 403:
        throw ForbiddenException(response.data["message"].toString());
      case 404:
        throw NotFoundException(response.data["message"].toString());
      case 422:
        throw UnprocessableContentException(
            response.data["message"].toString());
      case 500:
        throw InternalServerException(response.data["message"].toString());
      default:
        throw FetchDataException(
            'Error occured while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }

  Map<String, dynamic>? getApiHeaders({
    required Method method,
    bool? headerWithAuth,
    bool? isMultipart,
    bool urlEncodedPostReq = false,
  }) {
    Map<String, dynamic>? header = {};
    switch (method) {
      case Method.post:
        if (headerWithAuth == true && isMultipart == true) {
          header =
              ServerSettings.dioHeaderWithAuthMultipart(AppConstants.TOKEN);
        } else if (headerWithAuth == true && urlEncodedPostReq) {
          header =
              ServerSettings.dioHeaderWithAuthURLEncoded(AppConstants.TOKEN);
        } else if (headerWithAuth == true) {
          header = ServerSettings.dioHeaderWithAuth(AppConstants.TOKEN);
        } else {
          header = ServerSettings.headers;
        }
        break;
      case Method.get:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuth(AppConstants.TOKEN)
            : {
                "contentType": 'application/json',
                "Accept": "*/*",
              };
        break;
      case Method.put:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuthMultipart(AppConstants.TOKEN)
            : {
                "contentType": 'multipart/form-data',
              };
        break;
      case Method.patch:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuthMultipart(AppConstants.TOKEN)
            : {
                "contentType": 'multipart/form-data',
              };
        break;
      case Method.delete:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuthURLEncoded(AppConstants.TOKEN)
            : ServerSettings.dioHeaderWithAuthURLEncoded(AppConstants.TOKEN);
        break;
    }

    return header;
  }
}

enum Method { get, post, put, patch, delete }
