import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRepo {
  Future<Either<AuthException, AuthResponse>> loginUser ({
    required String email,
    required String password,
  });
  Future<Either<AuthException, AuthResponse>> registerUser({
    required Map<String,String> data,
    required String email,
    required String password,
  });
}
