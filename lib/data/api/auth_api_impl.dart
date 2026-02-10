import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecomm_app/core/constants/api_links.dart';
import 'package:ecomm_app/core/services/services.dart';
import 'package:ecomm_app/data/api/auth_api.dart';
import 'package:ecomm_app/data/models/error_model.dart';
import 'package:ecomm_app/data/models/user_model.dart';

class AuthApiImpl extends AuthApi {
  @override
  Future<Either<UserModel, ErrorModel>> signup({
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
      final response = await dio.post(
        "${ApiLinks.authUrl}/signup",
        data: json.encode(body),
      );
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
      return Right(ErrorModel.fromJson(dioException.response!.data));
    }
  }

  @override
  Future<Either<UserModel, ErrorModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final UserModel user = UserModel(email: email, password: password);
      final body = user.toJson();
      final response = await dio.post(
        "${ApiLinks.authUrl}/login",
        data: json.encode(body),
      );
      if (response.statusCode == 200) {
        final token = response.data["token"];
        AppServices.instance.sharedPreferences.setString("token", token);
        AppServices.instance.sharedPreferences.setString("email", email);
        AppServices.instance.sharedPreferences.setString("password", password);
        AppServices.instance.sharedPreferences.setString("AuthType", "Login");
        return Left(UserModel.fromJson(response.data['user']));
      }
      return Left(UserModel.fromJson(response.data));
    } on DioException catch (dioException) {
      log("Message: ${dioException.toString()}");
      return Right(ErrorModel.fromJson(dioException.response!.data));
    }
  }

  @override
  Future<Either<UserModel, ErrorModel>> googleLogin() async {
    await initialize();
    try {
      // الطريقة الجديدة للتوثيق
      final account = await googleSignIn.authenticate(scopeHint: scopes);
      final auth = account.authentication;
      final idToken = auth.idToken; // ما زالت موجودة
      log("Google Email: ${account.email}");
      final UserModel user = UserModel(
        username: account.displayName ?? '',
        email: account.email,
      );
      final body = user.toJson();

      // الآن ترسل الـ idToken إلى backend للتحقق وإنشاء جلسة / تسجيل مستخدم
      final response = await dio.post(
        '${ApiLinks.authUrl}/google',
        data: json.encode({'idToken': idToken, 'user': body}),
      );

      if (response.statusCode == 200) {
        AppServices.instance.sharedPreferences.setString("token", idToken);
        AppServices.instance.sharedPreferences.setString(
          "email",
          account.email,
        );
        AppServices.instance.sharedPreferences.setString("AuthType", "google");
        log("User: ${response.data['user']}");
        // تتوقع أن backend يعيد بيانات المستخدم أو توكن JWT خاص بك
        return Left(UserModel.fromJson(response.data['user']));
      } else {
        // خطأ من السيرفر
        log('Backend error: ${response.statusCode} ${response.data.body}');
        return Right(response.data['message']);
      }
    } on DioException catch (dioException) {
      log(
        'GoogleSignInException: ${dioException.response?.data}, ${dioException.response?.data}',
      );
      return Right(ErrorModel.fromJson(dioException.response!.data));
    }
  }

  @override
  Future<void> initialize() async {
    if (!initialized) {
      await googleSignIn.initialize(
        // تمرير serverClientId مهم، خصوصاً على Android بعد التحديث لـ v7+ :contentReference[oaicite:4]{index=4}
        serverClientId: serverClientId,
      );
      initialized = true;
    }
  }

  @override
  Future<void> signOut() async {
    await googleSignIn.signOut();
  }

  @override
  Future<Either<UserModel, ErrorModel>> sendEmail({
    required String email,
  }) async {
    final UserModel user = UserModel(email: email);
    final body = user.toJson();
    try {
      final response = await dio.post(
        "${ApiLinks.authUrl}/login/reset-password",
        data: json.encode(body),
      );
      if (response.statusCode == 200) {
        return Left(UserModel.fromJson(response.data));
      }
      return Left(UserModel.fromJson(response.data));
    } on DioException catch (dioException) {
      log("Message: ${dioException.response!.data["message"]}");
      log("Error: ${dioException.response!.data["error"]}");
      return Right(ErrorModel.fromJson(dioException.response!.data));
    }
  }

  @override
  Future<Either<UserModel, ErrorModel>> sendCode({
    required String email,
    required String code,
  }) async {
    final UserModel user = UserModel(email: email, verificationCode: code);
    final body = user.toJson();
    try {
      final response = await dio.post(
        "${ApiLinks.authUrl}/login/reset-password/verify-reset-code",
        data: json.encode(body),
      );
      if (response.statusCode == 200) {
        return Left(UserModel.fromJson(response.data));
      }
      return Left(UserModel.fromJson(response.data));
    } on DioException catch (dioException) {
      log("Message: ${dioException.response!.data}");
      return Right(ErrorModel.fromJson(dioException.response!.data));
    }
  }
}
