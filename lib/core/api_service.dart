import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'app_exception.dart';

class ApiService {
  final String baseUrl = "https://peanut.ifxdb.com/api";

  Future<dynamic> post(String url, Map<String, dynamic> body,
      {String? token}) async {
    var headers = {'Content-Type': 'application/json'};
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      return _returnResponse(response);
    } on SocketException {
      throw ('No Internet connection');
    }
  }

  dynamic _returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        var responseJson = json.decode(response.body);
        return responseJson;
      case 400:
        throw (response.body.toString());
      case 401:
      case 403:
        throw (response.body.toString());
      case 500:
      default:
        throw (
            'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }
}
