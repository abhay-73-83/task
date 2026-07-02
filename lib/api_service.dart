import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_data.dart';

const baseUrl = 'http://apislite.metabill.in';

Map<String, String> apiHeaders({bool token = false}) {
  return {
    'Content-Type': 'application/json',
    if (token && accessToken.isNotEmpty) 'Authorization': 'Bearer $accessToken',
  };
}

Map<String, String> commonBody() {
  return {
    'installid': '1234567890',
    'packagename': 'com.esjayit.metabilllite',
    'versioncode': '1',
  };
}

Future<Map<String, dynamic>> loginUser({
  required String orgCode,
  required String username,
  required String password,
}) async {
  final url = Uri.parse('$baseUrl/login');

  final response = await http.post(
    url,
    headers: apiHeaders(),
    body: jsonEncode({
      'orgcode': orgCode,
      'username': username,
      'password': password,
      ...commonBody(),
    }),
  );

  return jsonDecode(response.body);
}

Future<bool> refreshTokenApi() async {
  if (refreshToken.isEmpty) {
    return false;
  }

  try {
    final url = Uri.parse('$baseUrl/refreshtoken');

    final response = await http.post(
      url,
      headers: apiHeaders(),
      body: jsonEncode({'refreshtoken': refreshToken, ...commonBody()}),
    );

    final data = jsonDecode(response.body);

    if (data['statuscode'] == '1') {
      accessToken = data['access_token'] ?? '';
      refreshToken = data['refresh_token'] ?? '';
      await saveLoginData();
      return true;
    }
  } catch (e) {
    return false;
  }

  return false;
}

Future<Map<String, dynamic>> postWithRefresh(
  String endpoint,
  Map<String, dynamic> body,
) async {
  var data = await postApi(endpoint, body);

  if (data['statuscode'] == '12') {
    final isRefresh = await refreshTokenApi();
    if (isRefresh) {
      data = await postApi(endpoint, body);
    }
  }

  return data;
}

Future<Map<String, dynamic>> postApi(
  String endpoint,
  Map<String, dynamic> body,
) async {
  final url = Uri.parse('$baseUrl$endpoint');

  final response = await http.post(
    url,
    headers: apiHeaders(token: true),
    body: jsonEncode(body),
  );

  return jsonDecode(response.body);
}

Future<Map<String, dynamic>> getCategoryApi() {
  return postWithRefresh('/getcategorymast', {
    'orgid': orgId,
    'userid': userId,
    'pageNumber': '1',
    'pageSize': '20',
    ...commonBody(),
  });
}

Future<Map<String, dynamic>> addCategoryApi(String categoryName) {
  return postWithRefresh('/addcategorymast', {
    'orgid': orgId,
    'userid': userId,
    'categoryname': categoryName,
    ...commonBody(),
  });
}

Future<Map<String, dynamic>> editCategoryApi({
  required String id,
  required String categoryName,
  required String oldEditData,
}) {
  return postWithRefresh('/editcategorymast', {
    'id': id,
    'orgid': orgId,
    'userid': userId,
    'categoryname': categoryName,
    'oldeditdata': oldEditData,
    ...commonBody(),
  });
}

Future<Map<String, dynamic>> deleteCategoryApi(String id) {
  return postWithRefresh('/deletecategorymast', {
    'id': id,
    'orgid': orgId,
    'userid': userId,
    ...commonBody(),
  });
}
