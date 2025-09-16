import 'package:bytelogik_assignment/view/auth/login_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../modal/user_modal.dart';
import '../services/auth_service.dart';
import '../resource/snackbar_helper.dart';

// Provider for the AuthService to be passed into the ViewModel
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

// Provider for the AuthViewModel
final authViewModelProvider = Provider<AuthViewModel>((ref) {
  final authService = ref.read(authServiceProvider);
  return AuthViewModel(authService);
});



class AuthViewModel {
  final AuthService _authService;
  final GetStorage _storage = GetStorage();

  //AuthViewModel(this._authService);

  AuthViewModel(this._authService) {
    loadCurrentUser(); // Load user on initialization
  }

  UserModel? currentUserModel; // <-- Add this

  User? get currentUser => _authService.currentUser;

  // Fetch UserModel
  Future<void> loadCurrentUser() async {
    final user = _authService.currentUser;
    if (user != null) {
      currentUserModel = await _authService.getUserModelById(user.uid);
    }
  }


  // ******************************************** Sign Up Logic with Input Validation
  Future<void> handleSignUp({
    required String email,
    required String password,
    required String name,
  }) async {
    if (email.isEmpty || password.isEmpty || name.isEmpty) {
      SnackBarHelper.showError('All fields are required');
      return;
    }

    const emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    if (!RegExp(emailPattern).hasMatch(email)) {
      SnackBarHelper.showError('Please enter a valid email');
      return;
    }

    if (password.length < 6) {
      SnackBarHelper.showError('Password must be at least 6 characters');
      return;
    }

    try {
      final userCredential = await _authService.signUpWithEmail(email, password, name);
      if (userCredential != null) {
        SnackBarHelper.showSuccess('Account created successfully');
        await _storage.write('isLoggedIn', true);
      }
    } catch (e) {
      SnackBarHelper.showError('Sign up failed: ${e.toString()}');
    }
  }



  // Sign In Logic with Input Validation *******************************************
  Future<void> handleSignIn({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      SnackBarHelper.showError('All fields are required');
      return;
    }

    const emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    if (!RegExp(emailPattern).hasMatch(email)) {
      SnackBarHelper.showError('Please enter a valid email');
      return;
    }

    if (password.length < 6) {
      SnackBarHelper.showError('Password must be at least 6 characters');
      return;
    }

    try {
      final userCredential = await _authService.signInWithEmail(email, password);
      if (userCredential != null) {
        SnackBarHelper.showSuccess('Login successful');
        await _storage.write('isLoggedIn', true);
      }
    } catch (e) {
      SnackBarHelper.showError('Login failed: ${e.toString()}');
    }
  }

  // Google Sign In *******************************************************
  Future<void> handleGoogleSignIn() async {
    try {
      final userCredential = await _authService.signInWithGoogle();
      if (userCredential != null) {
        SnackBarHelper.showSuccess('Google sign-in successful');
        await _storage.write('isLoggedIn', true);
      }
    } catch (e) {
      SnackBarHelper.showError('Google sign-in failed: ${e.toString()}');
    }
  }

  // Sign Out *****************************************************
  Future<void> handleSignOut() async {
    try {
      await _authService.signOut();
      // Sign out from Google
      await GoogleSignIn().signOut();
      await _storage.write('isLoggedIn', false);
      Get.offAll(const LoginScreen());
      SnackBarHelper.showSuccess('Signed out successfully');
    } catch (e) {
      SnackBarHelper.showError('Sign out failed: ${e.toString()}');
    }
  }

 /// *********************************************************************

}
