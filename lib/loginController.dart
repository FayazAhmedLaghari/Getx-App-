import 'package:get/get.dart';

class LoginController extends GetxController {
  final RxString username = ''.obs;
  final RxString password = ''.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isLoginSuccess = false.obs;

  void validateAndLogin() {
    errorMessage.value = '';
    isLoginSuccess.value = false;

    // Validation
    if (username.value.isEmpty) {
      errorMessage.value = 'Username cannot be empty';
      return;
    }
    if (password.value.isEmpty) {
      errorMessage.value = 'Password cannot be empty';
      return;
    }
    if (username.value.length < 3) {
      errorMessage.value = 'Username must be at least 3 characters';
      return;
    }
    if (password.value.length < 6) {
      errorMessage.value = 'Password must be at least 6 characters';
      return;
    }

    loginApi();
  }

  Future<void> loginApi() async {
    isLoading.value = true;
    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      // Mock validation (replace with actual API call)
      if (username.value == 'user' && password.value == 'password') {
        isLoginSuccess.value = true;
        errorMessage.value = '';
        print('Login Successful!');
        // Navigate to home screen
        // Get.to(() => HomeScreen());
      } else {
        errorMessage.value = 'Invalid username or password';
        isLoginSuccess.value = false;
      }
    } catch (e) {
      errorMessage.value = 'Error: $e';
      isLoginSuccess.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  void clearFields() {
    username.value = '';
    password.value = '';
    errorMessage.value = '';
    isLoginSuccess.value = false;
  }
}
