import 'package:clean_starter_demo/core/constants/api_endpoints.dart';

import '../../../../../core/network/api_client.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';

abstract class AuthRemoteSource {
  Future<LoginResponse> login(LoginRequest request);
}

class AuthRemoteSourceImpl implements AuthRemoteSource {
  final ApiClient client;
  AuthRemoteSourceImpl(this.client);

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    final response = await client.post(
      ApiEndpoints.LOGIN,
      data: request.toJson(),
    );
    return LoginResponse.fromJson(response);
  }
}
