import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:local_auth/local_auth.dart';
import "package:dio/dio.dart"; import "../../../core/network/api_constants.dart";
import '../../../core/theme/theme.dart';
import '../../../core/greeting/time_greeting.dart';
import '../../../providers/auth_bloc.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/network/saved_accounts.dart';

class PreLoginScreen extends StatefulWidget {
  const PreLoginScreen({super.key});

  @override
  State<PreLoginScreen> createState() => _PreLoginScreenState();
}

class _PreLoginScreenState extends State<PreLoginScreen> {
  final _employeeIdController = TextEditingController();
  final _passwordController = TextEditingController();
  final _auth = LocalAuthentication();
  bool _obscurePassword = true;
  bool _isBiometricAvailable = false;
  bool _isMobile = false;
  bool _hasInternet = false;
  List<Map<String, dynamic>> _saved = [];

  @override
  void initState() {
    super.initState();
    _isMobile =
        !kIsWeb;
    _checkBiometricAvailability();
    _checkInternet();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    final list = await SavedAccounts.all();
    if (mounted) setState(() => _saved = list);
  }

  Future<void> _useSaved(final Map<String, dynamic> account) async {
    final bloc = context.read<AuthBloc>();
    await DioClient.setAuthToken('${account['token']}');
    final result = bloc.stream.firstWhere(
      (final s) => s is AuthAuthenticated || s is AuthUnauthenticated,
    );
    bloc.add(const AuthCheckRequested());
    final state = await result;
    if (state is AuthUnauthenticated && state.error.contains('kadaluarsa')) {
      await SavedAccounts.remove('${account['id']}');
      await _loadSaved();
    }
  }

  Future<void> _checkBiometricAvailability() async {
    if (!_isMobile) return;
    try {
      final available = await _auth.canCheckBiometrics;
      if (mounted) {
        setState(() => _isBiometricAvailable = available);
      }
    } catch (_) {
      if (mounted) setState(() => _isBiometricAvailable = false);
    }
  }

  Future<void> _checkInternet() async {
    try {
      final connected = (await Dio(BaseOptions(connectTimeout: const Duration(seconds: 5))).get("${ApiConstants.baseUrl}/auth/me", options: Options(headers: {"Accept": "application/json"}, validateStatus: (_) => true))).statusCode != null;
      if (mounted) setState(() => _hasInternet = connected);
    } catch (_) {
      if (mounted) setState(() => _hasInternet = false);
    }
  }

  Future<void> _handleLogin() async {
    await _checkInternet();
    if (!_hasInternet) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Tidak ada koneksi internet. Pastikan server Laragon aktif.',
            ),
            backgroundColor: AppColors.warning,
            duration: Duration(seconds: 4),
          ),
        );
      }
      return;
    }

    if (!mounted) return;
    context.read<AuthBloc>().add(
      LoginRequested(
        employeeId: _employeeIdController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  Future<void> _restoreSession() async {
    final bloc = context.read<AuthBloc>();
    final messenger = ScaffoldMessenger.of(context);
    var token = await DioClient.getAuthToken();
    if (token == null || token.isEmpty) {
      final saved = await SavedAccounts.all();
      if (saved.length == 1) {
        token = '${saved.first['token']}';
        await DioClient.setAuthToken(token);
      }
    }
    if (token == null || token.isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Masuk dengan ID dan kata sandi dulu.')),
      );
      return;
    }
    bloc.add(const AuthCheckRequested());
  }

  Future<void> _handleBiometricLogin() async {
    if (!_isMobile) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Biometrik hanya tersedia di aplikasi mobile'),
            backgroundColor: AppColors.warning,
          ),
        );
      }
      return;
    }
    try {
      final authenticated = await _auth.authenticate(
        localizedReason: 'Silahkan autentikasi untuk masuk ke Absensi Heurify',
        persistAcrossBackgrounding: true,
        biometricOnly: true,
      );
      if (authenticated && mounted) {
        await _restoreSession();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Biometrik gagal: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(final BuildContext context) {

    return AutofillGroup(child: BlocListener<AuthBloc, AuthState>(
      listener: (final context, final state) {
        if (state is AuthAuthenticated) {
          TextInput.finishAutofillContext();
          Navigator.pushReplacementNamed(context, '/live-team-hub');
        } else if (state is AuthUnauthenticated) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 5),
            ),
          );
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (final context, final state) {
          final isLoading = state is AuthLoading;
          final greeting = TimeGreeting.getGreeting(DateTime.now());

          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Text(
                          greeting.text,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            letterSpacing: 1.2,
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: -0.2, end: 0),
                    const SizedBox(height: 8),
                    Text(
                      TimeGreeting.formatDate(DateTime.now()),
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
                    const SizedBox(height: 32),
                    Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.heurifyBlueSoft,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.access_time,
                                  size: 64,
                                  color: AppColors.primary,
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'Kehadiran Kontekstual',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.onSurface,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Irisan waktu tim & ritme keseimbangan kerja',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 800.ms, delay: 400.ms)
                        .scale(delay: 400.ms),
                    const SizedBox(height: 48),
                    Container(
                          decoration: AppTheme.silkyCardDecoration,
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'Masuk ke Akun',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 24),
                              TextField(
                                controller: _employeeIdController, autofillHints: const [AutofillHints.username], textInputAction: TextInputAction.next, onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                                decoration: const InputDecoration(
                                  labelText: 'ID Karyawan / Email Kerja',
                                  hintText: 'Masukkan ID atau email Anda',
                                  prefixIcon: Icon(Icons.person_outline),
                                ),
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _passwordController, autofillHints: const [AutofillHints.password],
                                obscureText: _obscurePassword, textInputAction: TextInputAction.done, onSubmitted: (_) { if (!isLoading) _handleLogin(); },
                                decoration: InputDecoration(
                                  labelText: 'Kata Sandi / PIN',
                                  hintText: 'Masukkan kata sandi',
                                  prefixIcon: const Icon(Icons.lock_outline),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: AppColors.heurifyGrey,
                                    ),
                                    onPressed: () => setState(
                                      () =>
                                          _obscurePassword = !_obscurePassword,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              SizedBox(
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: isLoading ? null : _handleLogin,
                                  child: isLoading
                                      ? const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation(
                                              Colors.white,
                                            ),
                                          ),
                                        )
                                      : const Text('Masuk'),
                                ),
                              ),
                              const SizedBox(height: 16),
                              if (_isMobile && _isBiometricAvailable)
                                OutlinedButton.icon(
                                  onPressed: _handleBiometricLogin,
                                  icon: const Icon(Icons.fingerprint),
                                  label: const Text('Masuk dengan Biometrik'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.heurifyPink,
                                    side: const BorderSide(
                                      color: AppColors.heurifyPinkLight,
                                    ),
                                    minimumSize: const Size(
                                      double.infinity,
                                      50,
                                    ),
                                  ),
                                ),
                              if (_saved.isNotEmpty) ...[
                                const SizedBox(height: 16),
                                const Text(
                                  'Login yang sudah ada',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                                for (final a in _saved)
                                  ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: const Icon(Icons.account_circle),
                                    title: Text('${a['name']}'),
                                    subtitle: Text('${a['employee_id']}'),
                                    onTap: isLoading ? null : () => _useSaved(a),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.close),
                                      tooltip: 'Hapus akun',
                                      onPressed: isLoading
                                          ? null
                                          : () async {
                                              await SavedAccounts.forget(a);
                                              await _loadSaved();
                                            },
                                    ),
                                  ),
                              ],
                              const SizedBox(height: 12),
                              TextButton(onPressed: () => Navigator.pushNamed(context, '/register'), child: const Text('Belum punya akun? Daftar')),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: _hasInternet
                                      ? AppColors.success.withValues(alpha: 0.1)
                                      : AppColors.error.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: _hasInternet
                                        ? AppColors.success
                                        : AppColors.error,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _hasInternet
                                          ? Icons.wifi
                                          : Icons.wifi_off,
                                      size: 16,
                                      color: _hasInternet
                                          ? AppColors.success
                                          : AppColors.error,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      _hasInternet
                                          ? 'Server terhubung'
                                          : 'Server tidak terjangkau',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: _hasInternet
                                            ? AppColors.success
                                            : AppColors.error,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 800.ms)
                        .scale(delay: 800.ms),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.heurifyGreySoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.heurifySilver),
                      ),
                      child: const Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.security,
                                size: 18,
                                color: AppColors.heurifyGreyDark,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Privasi & Validasi Momen',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.heurifyGreyDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Data lokasi dan sensor digunakan secara ephemeral untuk validasi kehadiran tanpa pelacakan rute invasif.',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.heurifyGreyDark,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ));
  }
}
