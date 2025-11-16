import 'package:fake_online_store/viewmodel/auth_bloc/auth_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:fake_online_store/viewmodel/auth_bloc/auth_bloc.dart';
import 'package:fake_online_store/viewmodel/auth_bloc/auth_state.dart';
import 'package:fake_online_store/screens/wave_clipper.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          context.go('/home?username=${emailController.text}');
        } else if (state is AuthFailure) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: Text(
                'Error',
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
              content: Text(
                state.message,
                style: GoogleFonts.poppins(),
              ),
            ),
          );
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return _buildLoginUI(context, state is AuthLoading);
        },
      ),
    );
  }

  Widget _buildLoginUI(BuildContext context, bool isLoading) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(

          children: [
            ClipPath(
              clipper: WaveClipper(),
              child: Container(
                height: 230,
                color: Colors.pink,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 400, 
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: _buildForm(isLoading),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            Text(
              "Join with",
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _SocialIcon(icon: FontAwesomeIcons.google),
                SizedBox(width: 12),
                _SocialIcon(icon: FontAwesomeIcons.twitter),
                SizedBox(width: 12),
                _SocialIcon(icon: FontAwesomeIcons.linkedinIn),
                SizedBox(width: 12),
                _SocialIcon(icon: FontAwesomeIcons.facebook),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(bool isLoading) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [ 
          Text(
            'Login',
            style: GoogleFonts.poppins(
              fontSize: 28,
              color: Colors.pink.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          TextFormField(
            controller: emailController,
            validator: (value) => value!.isEmpty ? "Please enter your email" : null,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.email_outlined, color: Colors.grey.shade600),
              hintText: "yourmail@gmail.com",
              hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400),
              enabledBorder: _border(),
              focusedBorder: _border(),
            ),
            style: GoogleFonts.poppins(),
          ),

          const SizedBox(height: 20),

          TextFormField(
            controller: passwordController,
            obscureText: isObscure,
            validator: (value) => value!.isEmpty ? "Please enter your password" : null,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey.shade600),
              hintText: "Enter your password",
              hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400),
              suffixIcon: IconButton(
                icon: Icon(
                  isObscure ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey.shade600,
                ),
                onPressed: () => setState(() => isObscure = !isObscure),
              ),
              enabledBorder: _border(),
              focusedBorder: _border(),
            ),
            style: GoogleFonts.poppins(),
          ),

          const SizedBox(height: 10),

          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Forgot password ?",
              style: GoogleFonts.poppins(
                color: Colors.pink.shade600,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 30),

          Center(
            child: SizedBox(
              width: 240,
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthBloc>().add(
                            AuthButton(
                              emailController.text.trim(),
                              passwordController.text.trim(),
                            ),
                          );
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        'Login',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder _border() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  const _SocialIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: Colors.pink,
      child: FaIcon(icon, color: Colors.white, size: 18),
    );
  }
}
