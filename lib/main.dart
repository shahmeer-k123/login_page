import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: LoginPage()));

// Responsive breakpoints
const double _kMobileBreakpoint = 600;
const double _kDesktopBreakpoint = 1024;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // LayoutBuilder drives both responsive sizing and adaptive switching
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double width = constraints.maxWidth;

          if (width >= _kDesktopBreakpoint) {
            // Adaptive: desktop two-panel layout
            return _DesktopLayout(
              formKey: _formKey,
              obscurePassword: _obscurePassword,
              onToggleObscure: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            );
          } else if (width >= _kMobileBreakpoint) {
            // Adaptive: tablet centred-card layout
            return _TabletLayout(
              formKey: _formKey,
              obscurePassword: _obscurePassword,
              onToggleObscure: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            );
          } else {
            // Adaptive: mobile single-column layout
            return _MobileLayout(
              formKey: _formKey,
              obscurePassword: _obscurePassword,
              onToggleObscure: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              horizontalPadding: width * 0.08,
            );
          }
        },
      ),
    );
  }
}

// ─── Adaptive layouts ────────────────────────────────────────────────────────

/// Mobile: single-column scrollable form, fluid horizontal padding.
class _MobileLayout extends StatelessWidget {
  const _MobileLayout({
    required this.formKey,
    required this.obscurePassword,
    required this.onToggleObscure,
    required this.horizontalPadding,
  });

  final GlobalKey<FormState> formKey;
  final bool obscurePassword;
  final VoidCallback onToggleObscure;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 60,
      ),
      child: LoginForm(
        formKey: formKey,
        obscurePassword: obscurePassword,
        onToggleObscure: onToggleObscure,
        titleFontSize: 28,
        subtitleFontSize: 14,
        buttonHeight: 50,
      ),
    );
  }
}

/// Tablet: centred card with fixed max-width, larger spacing.
class _TabletLayout extends StatelessWidget {
  const _TabletLayout({
    required this.formKey,
    required this.obscurePassword,
    required this.onToggleObscure,
  });

  final GlobalKey<FormState> formKey;
  final bool obscurePassword;
  final VoidCallback onToggleObscure;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
          child: LoginForm(
            formKey: formKey,
            obscurePassword: obscurePassword,
            onToggleObscure: onToggleObscure,
            titleFontSize: 32,
            subtitleFontSize: 16,
            buttonHeight: 55,
          ),
        ),
      ),
    );
  }
}

/// Desktop: two-panel layout — branding on the left, form on the right.
class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout({
    required this.formKey,
    required this.obscurePassword,
    required this.onToggleObscure,
  });

  final GlobalKey<FormState> formKey;
  final bool obscurePassword;
  final VoidCallback onToggleObscure;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left branding panel
        Expanded(
          flex: 5,
          child: Container(
            color: const Color(0xFF424242),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_person, size: 80, color: Colors.white),
                SizedBox(height: 24),
                Text(
                  'Welcome Back',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Sign in to access your account and continue where you left off.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Right form panel
        Expanded(
          flex: 5,
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 440),
                padding:
                    const EdgeInsets.symmetric(horizontal: 48, vertical: 60),
                child: LoginForm(
                  formKey: formKey,
                  obscurePassword: obscurePassword,
                  onToggleObscure: onToggleObscure,
                  titleFontSize: 32,
                  subtitleFontSize: 16,
                  buttonHeight: 55,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Shared form widget ───────────────────────────────────────────────────────

/// The login form, parameterised for different responsive sizes.
class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.formKey,
    required this.obscurePassword,
    required this.onToggleObscure,
    required this.titleFontSize,
    required this.subtitleFontSize,
    required this.buttonHeight,
  });

  final GlobalKey<FormState> formKey;
  final bool obscurePassword;
  final VoidCallback onToggleObscure;
  final double titleFontSize;
  final double subtitleFontSize;
  final double buttonHeight;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome Back',
            style: TextStyle(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF424242),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Log in to your account to continue',
            style: TextStyle(color: Colors.grey, fontSize: subtitleFontSize),
          ),
          const SizedBox(height: 40),

          // Email field
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: 'Email',
              labelStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              prefixIcon:
                  const Icon(Icons.email_outlined, color: Colors.grey),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              if (!RegExp(r'^[\w][\w\-.]*@([\w\-]+\.)+[\w\-]{2,}$')
                  .hasMatch(value)) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          // Password field with visibility toggle
          TextFormField(
            obscureText: obscurePassword,
            decoration: InputDecoration(
              labelText: 'Password',
              labelStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              prefixIcon:
                  const Icon(Icons.lock_outline, color: Colors.grey),
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: onToggleObscure,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              if (value.length < 8) {
                return 'Password must be at least 8 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 10),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'Forgot Password?',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Login button — full width, height adapts to breakpoint
          SizedBox(
            width: double.infinity,
            height: buttonHeight,
            child: ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  // Handle login
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF424242),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Login',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}