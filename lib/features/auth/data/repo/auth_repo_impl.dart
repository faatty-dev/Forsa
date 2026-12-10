import 'package:dartz/dartz.dart';
import 'package:forsa_plus/features/auth/data/repo/auth_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepoImpl implements AuthRepo {
  final SupabaseClient supabaseClient;

  AuthRepoImpl({required this.supabaseClient});

  @override
  Future<Either<AuthException, AuthResponse>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      AuthResponse response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return Right(response);
    } on AuthException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<AuthException, AuthResponse>> registerUser({
    required Map<String, String> data,
    required String email,
    required String password,
  }) async {
    try {
      AuthResponse response = await supabaseClient.auth.signUp(
        email: email.trim(),
        password: password,
        data: data,
      );
      return Right(response);
    } on AuthException catch (e) {
      return Left(e);
    }
  }
}
