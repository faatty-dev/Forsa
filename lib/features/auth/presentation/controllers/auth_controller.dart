import 'dart:developer';
import 'package:forsa_plus/core/enums/login_sates.dart';
import 'package:forsa_plus/core/enums/register_states.dart';
import 'package:forsa_plus/core/utils/custom_snackbar.dart';
import 'package:forsa_plus/features/auth/data/repo/auth_repo.dart';
import 'package:forsa_plus/features/auth/data/repo/auth_repo_impl.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  RxBool isChecked = false.obs;
  Rx<LoginSates> loginState = LoginSates.initial.obs;
  Rx<RegisterStates> registerState = RegisterStates.initial.obs;
  String emailValue = "not_set_yet";
  final SupabaseClient supabaseClient = Supabase.instance.client;
  late AuthRepo authRepo;

  @override
  void onInit() {
    super.onInit();
    authRepo = AuthRepoImpl(supabaseClient: supabaseClient);
  }

  void updateCheckBox() {
    isChecked.value = !isChecked.value;
  }

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    if (!_validateEmail(email) || !_validatePassword(password)) {
      return;
    }

    loginState.value = LoginSates.loading;
    emailValue = email;
    var result = await authRepo.loginUser(email: email, password: password);
    result.fold(
      (failure) {
        loginState.value = LoginSates.failure;
        loginState.value = LoginSates.failure;
        String errorMessage = getErrorMessage(failure.code!);
        CustomSnackBar.showError(title: "Error", message: errorMessage);
      },
      (response) {
        loginState.value = LoginSates.success;
      },
    );
  }

  Future<void> signUp({
    required String firstName,
    required String lName,
    required String email,
    required String password,
  }) async {
    if (!_validateEmail(email) ||
        !_validatePassword(password) ||
        !_validateEntry(firstName) ||
        !_validateEntry(lName)) {
      return;
    }
      registerState.value = RegisterStates.loading;
      var response = await authRepo.registerUser(
        email: email,
        password: password,
        data: {
          "display_name": "$firstName $lName",
        },
      );
       // insert the data
      await supabaseClient.from("users").insert({
        "email": email,
        "fName": firstName,
        "lName": lName,
        "password": password,
      });
      response.fold((failure) {
        registerState.value = RegisterStates.failure;
        String errorMessage = getErrorMessage(failure.code!);
        CustomSnackBar.showError(title: "Error", message: errorMessage);
      }, (response) {
        registerState.value = RegisterStates.success;
      });
    
  }


  Future<void> signOut() async {
    await supabaseClient.auth.signOut();
  }

  bool _validateEmail(String email) {
    if (email.isEmpty || !GetUtils.isEmail(email)) {
      CustomSnackBar.showError(
          title: "Error", message: "Invalid email format.");
      return false;
    }
    return true;
  }

  String? _userName;

  Future<String?> getUserData() async {
    if (_userName != null) {
      return _userName;
    }

    var data = await supabaseClient
        .from('users')
        .select('fName,lName')
        .eq('email', emailValue);
    _userName = "${data.first['fName']} ${data.first['lName']}";
    return _userName;
  }

  bool _validatePassword(String password) {
    if (password.isEmpty || password.length < 6) {
      CustomSnackBar.showError(
          title: "Error", message: "Password must be at least 6 characters.");
      return false;
    }
    return true;
  }

  bool _validateEntry(String value) {
    if (value.isEmpty) {
      CustomSnackBar.showError(
          title: "Error", message: "first Name & last Name  can't be empty");
      return false;
    }
    return true;
  }

  String getErrorMessage(String errorCode) {
    log(errorCode);
    switch (errorCode) {
      case 'email_address_invalid':
        return "The email address is invalid.";
      case 'invalid_credentials':
        return "No user found with this email or Incorrect password. Please try again.";
      case 'user_already_exists':
        return "This email is already in use.";
      case 'email_not_confirmed':
        return "Please confirm your email";
      default:
        return "An unknown error occurred.";
    }
  }
}
