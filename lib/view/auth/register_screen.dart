import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_mini_app/view/auth/login_screen.dart';
import 'package:flutter_e_commerce_mini_app/viewmodels/auth_viewmodel.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  String? _nameValidator(String? v) {
    final value = v?.trim() ?? "";
    if (value.isEmpty) return "Name is required";
    if (value.length < 3) return "Enter a valid name";
    return null;
  }

  String? _emailValidator(String? v) {
    final value = v?.trim() ?? "";
    if (value.isEmpty) return "Email is required";
    final emailReg = RegExp(r"^[^\s@]+@[^\s@]+\.[^\s@]+$");
    if (!emailReg.hasMatch(value)) return "Enter a valid email";
    return null;
  }

  String? _passValidator(String? v) {
    final value = v ?? "";
    if (value.isEmpty) return "Password is required";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  String? _confirmValidator(String? v) {
    final value = v ?? "";
    if (value.isEmpty) return "Confirm password is required";
    if (value != _passCtrl.text) return "Passwords do not match";
    return null;
  }

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;

    final authVM = context.read<AuthViewModel>();

    final ok = await authVM.register(
      _nameCtrl.text,
      _emailCtrl.text,
      _passCtrl.text,
    );

    if (!mounted) return;

    if (ok) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      final msg = authVM.error ?? "Register failed";
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFFFF3E8)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 80),

                  Text(
                    'Create Account',
                    style: GoogleFonts.montserrat(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E1E1E),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Sign up to get started!',
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 35),

                  _buildInputField(
                    controller: _nameCtrl,
                    hint: "Full Name",
                    keyboardType: TextInputType.name,
                    validator: _nameValidator,
                  ),

                  const SizedBox(height: 16),

                  _buildInputField(
                    controller: _emailCtrl,
                    hint: "Email Address",
                    keyboardType: TextInputType.emailAddress,
                    validator: _emailValidator,
                  ),

                  const SizedBox(height: 16),

                  Consumer<AuthViewModel>(
                    builder: (context, authVM, _) {
                      return _buildInputField(
                        controller: _passCtrl,
                        keyboardType: TextInputType.visiblePassword,
                        hint: "Password",
                        isPassword: authVM.isPasswordHidden,
                        validator: _passValidator,
                        suffixIcon: IconButton(
                          icon: Icon(
                            authVM.isPasswordHidden
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.grey,
                          ),
                          onPressed: authVM.togglePasswordVisibility,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  Consumer<AuthViewModel>(
                    builder: (context, authVM, _) {
                      return _buildInputField(
                        controller: _confirmCtrl,
                        keyboardType: TextInputType.visiblePassword,
                        hint: "Confirm Password",
                        isPassword: authVM.isConfirmPasswordHidden,
                        validator: _confirmValidator,
                        suffixIcon: IconButton(
                          icon: Icon(
                            authVM.isConfirmPasswordHidden
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.grey,
                          ),
                          onPressed: authVM.toggleConfirmPasswordVisibility,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  Consumer<AuthViewModel>(
                    builder: (context, authVM, _) {
                      return SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF7A00),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 3,
                          ),
                          onPressed: authVM.isLoading ? null : _onRegister,
                          child: authVM.isLoading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  "Register",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account? "),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(3, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          suffixIcon: suffixIcon,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
