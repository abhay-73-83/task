import 'package:shared_preferences/shared_preferences.dart';

String userId = '';
String orgId = '';
String accessToken = '';
String refreshToken = '';

Future<void> saveLoginData() async {
  final pref = await SharedPreferences.getInstance();
  await pref.setString('userid', userId);
  await pref.setString('orgid', orgId);
  await pref.setString('access_token', accessToken);
  await pref.setString('refresh_token', refreshToken);
}

Future<bool> loadLoginData() async {
  final pref = await SharedPreferences.getInstance();

  userId = pref.getString('userid') ?? '';
  orgId = pref.getString('orgid') ?? '';
  accessToken = pref.getString('access_token') ?? '';
  refreshToken = pref.getString('refresh_token') ?? '';

  return userId.isNotEmpty && orgId.isNotEmpty && refreshToken.isNotEmpty;
}
