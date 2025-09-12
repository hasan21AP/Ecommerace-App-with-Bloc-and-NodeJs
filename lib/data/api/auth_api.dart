import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecomm_app/core/constants/api_links.dart';
import 'package:ecomm_app/core/services/services.dart';
import 'package:ecomm_app/data/models/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthApi {
  final Dio _dio = Dio(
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
      final response = await _dio.post("/signup", data: json.encode(body));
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
      final response = await _dio.post("/login", data: json.encode(body));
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
      return Right(dioException.response!.data["message"]);
    }
  }
}

class GoogleAuthService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiLinks.baseUrl, // لو محاكي Android
      headers: {"Content-Type": "application/json"},
    ),
  );

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  bool _initialized = false;

  // يجب تزويد هذه القيم
  final String serverClientId =
      '910384809274-a4bb3htvrcqib12a9toiq90cc9pinhp8.apps.googleusercontent.com';
  final String clientId =
      '910384809274-b0h1coin42gj1vgl6f2leup9k0201rdt.apps.googleusercontent.com';
  final List<String> scopes = <String>[
    'email',
    'profile',
    // أي scopes إضافية إذا احتجت
  ];

  Future<void> initialize() async {
    if (!_initialized) {
      await _googleSignIn.initialize(
        // تمرير serverClientId مهم، خصوصاً على Android بعد التحديث لـ v7+ :contentReference[oaicite:4]{index=4}
        serverClientId: serverClientId,
      );
      _initialized = true;
    }
  }

  Future<Either<UserModel, String>> signIn() async {
    await initialize();
    try {
      // الطريقة الجديدة للتوثيق
      final account = await _googleSignIn.authenticate(scopeHint: scopes);
      final auth = account.authentication;
      final idToken = auth.idToken; // ما زالت موجودة
      log("Google Email: ${account.email}");
      final UserModel user = UserModel(
        username: account.displayName ?? '',
        email: account.email,
      );
      final body = user.toJson();

      // الآن ترسل الـ idToken إلى backend للتحقق وإنشاء جلسة / تسجيل مستخدم
      final response = await _dio.post(
        '${ApiLinks.baseUrl}/google-login',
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
      return Right(dioException.response?.data['message']);
    } on GoogleSignInException catch (googleSignInException) {
      log('GoogleSignInException: $googleSignInException');
      return Right(googleSignInException.code.toString());
    } catch (e) {
      log('Unexpected error: $e');
      return Right("Unexpected error: $e");
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}
