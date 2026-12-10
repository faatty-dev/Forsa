import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: 'secret.env') 
abstract class Env {
  @EnviedField(varName: 'API_KEY', obfuscate: true) 
  static final String myApiKey = _Env.myApiKey;
}