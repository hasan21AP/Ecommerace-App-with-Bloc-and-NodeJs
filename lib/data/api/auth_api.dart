import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecomm_app/core/constants/api_links.dart';
import 'package:ecomm_app/core/services/services.dart';
import 'package:ecomm_app/data/models/user_model.dart';

class AuthApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiLinks.baseUrl, // لو محاكي Android
      headers: {"Content-Type": "application/json"},
    ),
  );

  Future<Either<UserModel, String>> signup({
    String username = "",
    required String email,
    required String password,
  }) async {
    try {
      final UserModel user = UserModel(
        username: username,
        email: email,
        password: password,
      );
      final body = user.toJson();
      final response = await dio.post("/signup", data: json.encode(body));
      if (response.statusCode == 200) {
        log("Message: ${response.data}");
        return Left(UserModel.fromJson(response.data['user']));
      }
      if (response.statusCode == 400) {
        log("Message: ${response.data}");
        return left(UserModel.fromJson(response.data));
      }
      return Left(UserModel.fromJson(response.data));
    } on DioException catch (dioException) {
      log("Message: ${dioException.response!.data["message"]}");
      return Right(dioException.response!.data["message"]);
    }
  }

  Future<Either<UserModel, String>> login({
    required String email,
    required String password,
  }) async {
    try {
      final UserModel user = UserModel(email: email, password: password);
      final body = user.toJson();
      final response = await dio.post("/login", data: json.encode(body));
      if (response.statusCode == 200) {
        final token = response.data["token"];
        AppServices.instance.sharedPreferences.setString("token", token);
        AppServices.instance.sharedPreferences.setString("email", email);
        AppServices.instance.sharedPreferences.setString("password", password);
        log("user: ${response.data}");
        log(
          "token: ${AppServices.instance.sharedPreferences.getString("token")}",
        );
        return Left(UserModel.fromJson(response.data['user']));
      }
      return Left(UserModel.fromJson(response.data));
    } on DioException catch (dioException) {
      log("Message: ${dioException.toString()}");
      return Right(dioException.response!.data["message"]);
    }
  }
}
