import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecomm_app/core/constants/api_links.dart';
import 'package:ecomm_app/data/models/error_model.dart';
import 'package:ecomm_app/data/models/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class AuthApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiLinks.baseUrl, // لو محاكي Android
      headers: {"Content-Type": "application/json"},
    ),
  );

  final GoogleSignIn googleSignIn = GoogleSignIn.instance;

  bool initialized = false;

  // يجب تزويد هذه القيم
  final String serverClientId = ApiLinks.serverClientIdLink;
  final String clientId = ApiLinks.clientIdLink;
  final List<String> scopes = <String>[
    'email',
    'profile',
    // أي scopes إضافية إذا احتجت
  ];

  Future<void> initialize();

  Future<Either<UserModel, ErrorModel>> signup({
    String username = "",
    required String email,
    required String password,
  });

  Future<Either<UserModel, ErrorModel>> login({
    required String email,
    required String password,
  });

  Future<Either<UserModel, ErrorModel>> googleLogin();

  Future<void> signOut();

  Future<Either<UserModel, ErrorModel>> sendEmail({required String email});

  Future<Either<UserModel, ErrorModel>> sendCode({
    required String email,
    required String code,
  });
}
