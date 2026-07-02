import 'package:clareza_financeira/core/routes/app_routes.dart';
import 'package:clareza_financeira/core/theme/app_colors.dart';
import 'package:clareza_financeira/core/services/secure_storage_service.dart';
import 'package:clareza_financeira/features/auth/presentation/providers/auth_provider.dart';
import 'package:clareza_financeira/features/auth/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const String _rememberEmailKey = 'remember_email';
  static const String _rememberPasswordKey = 'remember_password';

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _storage = SecureStorageService();

  bool _rememberCredentials = false;

  @override
  void initState() {
    super.initState();
    _loadRememberedCredentials();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadRememberedCredentials() async {
    final savedEmail = await _storage.read(_rememberEmailKey);
    final savedPassword = await _storage.read(_rememberPasswordKey);

    if (!mounted) {
      return;
    }

    if (savedEmail != null && savedPassword != null) {
      setState(() {
        _emailController.text = savedEmail;
        _passwordController.text = savedPassword;
        _rememberCredentials = true;
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final success = await authProvider.login(
      _emailController.text,
      _passwordController.text,
    );

    if (success) {
      if (_rememberCredentials) {
        await _storage.write(_rememberEmailKey, _emailController.text);
        await _storage.write(_rememberPasswordKey, _passwordController.text);
      } else {
        await _storage.delete(_rememberEmailKey);
        await _storage.delete(_rememberPasswordKey);
      }
    }

    if (!success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authProvider.errorMessage ?? 'Ocorreu um erro.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final hasServerError = authProvider.errorMessage != null && authProvider.errorMessage!.isNotEmpty;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBFC), Color(0xFFFFF1F4), Color(0xFFFFFBFC)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const AppLogo(),
                          const SizedBox(height: 36),
                          Text(
                            'Bem-vindo',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.4,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Acesse sua conta para continuar.',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.darkGrey,
                                  height: 1.35,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 28),
                          TextFormField(
                            controller: _emailController,
                            decoration: const InputDecoration(labelText: 'E-mail'),
                            keyboardType: TextInputType.emailAddress,
                            onChanged: (_) {
                              context.read<AuthProvider>().clearError();
                            },
                            validator: (value) {
                              if (value == null || !value.contains('@')) {
                                return 'Por favor, insira um e-mail valido.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _passwordController,
                            decoration: const InputDecoration(labelText: 'Senha'),
                            obscureText: true,
                            onChanged: (_) {
                              context.read<AuthProvider>().clearError();
                            },
                            validator: (value) {
                              if (value == null || value.length < 6) {
                                return 'A senha deve ter pelo menos 6 caracteres.';
                              }
                              return null;
                            },
                          ),
                          if (hasServerError) ...[
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.errorContainer,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                authProvider.errorMessage!,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: Theme.of(context).colorScheme.onErrorContainer,
                                    ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 6),
                          CheckboxListTile(
                            value: _rememberCredentials,
                            onChanged: (value) {
                              setState(() {
                                _rememberCredentials = value ?? false;
                              });
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Lembrar usuario e senha'),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => Navigator.of(context).pushNamed(AppRoutes.forgotPassword),
                              child: const Text('Esqueci minha senha'),
                            ),
                          ),
                          const SizedBox(height: 18),
                          if (authProvider.state == AuthState.loading)
                            const Center(child: CircularProgressIndicator())
                          else
                            ElevatedButton(
                              onPressed: _submit,
                              child: const Text('Entrar'),
                            ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Nao tem uma conta?'),
                              TextButton(
                                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.register),
                                child: const Text('Crie uma agora'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
