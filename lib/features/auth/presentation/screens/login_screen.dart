import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/components/custom_text_field.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../main_wrapper.dart'; // Vamos criar esse arquivo já já

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              
              // --- ÁREA DA LOGO ---
              Center(
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: AppColors.mustard,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(PhosphorIconsBold.notebook, size: 48),
                ),
              ),
              const SizedBox(height: 32),
              
              Text(
                'Welcome Back!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to continue your journey',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 48),

              // Inputs
              const CustomTextField(
                hint: 'Email',
                prefixIcon: PhosphorIconsRegular.envelope,
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                hint: 'Password',
                isPassword: true,
                prefixIcon: PhosphorIconsRegular.lock,
              ),

              const SizedBox(height: 24),

              // Botão de Login (Amarelo Mostarda)
              ElevatedButton(
                onPressed: () {
                  // Simulação de Login -> Vai para a Home
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainWrapper()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mustard,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Log In',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              const Spacer(),

              // Rodapé para Registro
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      // Navegar para registro (Faremos depois)
                    },
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}