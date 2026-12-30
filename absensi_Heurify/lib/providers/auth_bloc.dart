import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/auth_model.dart';
import '../core/network/dio_client.dart';
import '../core/network/saved_accounts.dart';
import '../core/ui/form_helpers.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String employeeId;
  final String password;

  const LoginRequested({required this.employeeId, required this.password});

  @override
  List<Object?> get props => [employeeId, password];
}

class BiometricLoginRequested extends AuthEvent {
  final String employeeId;
  final String biometricTemplateId;

  const BiometricLoginRequested({
    required this.employeeId,
    required this.biometricTemplateId,
  });

  @override
  List<Object?> get props => [employeeId, biometricTemplateId];
}

class AuthLoggedOut extends AuthEvent {
  const AuthLoggedOut();
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final LoginResponse response;

  const AuthAuthenticated(this.response);

  @override
  List<Object?> get props => [response];
}

class AuthUnauthenticated extends AuthState {
  final String error;

  const AuthUnauthenticated(this.error);

  @override
  List<Object?> get props => [error];
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  String? get currentEmployeeId {
    final s = state;
    if (s is AuthAuthenticated) {
      return s.response.user.employeeId;
    }
    return null;
  }

  User? get currentUser {
    final s = state;
    if (s is AuthAuthenticated) {
      return s.response.user;
    }
    return null;
  }

  Future<void> _remember(final LoginResponse r) => SavedAccounts.save(
        id: r.user.id,
        name: r.user.fullName,
        employeeId: r.user.employeeId,
        token: r.token,
      );

  AuthBloc() : super(const AuthInitial()) {
    on<LoginRequested>((final event, final emit) async {
      emit(const AuthLoading());
      try {
        final response = await DioClient.instance.post(
          '/auth/login',
          data: {
            'employee_id': event.employeeId,
            'password': event.password,
          },
        );
        if (response.statusCode == 200) {
          final loginResponse = LoginResponse.fromJson(response.data);
          await DioClient.setAuthToken(loginResponse.token);
          await _remember(loginResponse);
          emit(AuthAuthenticated(loginResponse));
        } else {
          emit(const AuthUnauthenticated('Login gagal. Silakan coba lagi.'));
        }
      } on DioException catch (e) {
        emit(AuthUnauthenticated(e.response?.statusCode == 429
            ? 'Terlalu banyak percobaan. Tunggu satu menit.'
            : apiError(e)));
      } catch (e) {
        emit(const AuthUnauthenticated('Login gagal. Silakan coba lagi.'));
      }
    });

    on<BiometricLoginRequested>((final event, final emit) async {
      emit(const AuthLoading());
      try {
        emit(const AuthUnauthenticated('Biometrik belum diimplementasi di backend.'));
      } catch (e) {
        emit(AuthUnauthenticated('Terjadi kesalahan: $e'));
      }
    });

    on<AuthLoggedOut>((final event, final emit) async {
      await DioClient.clearAuthToken();
      emit(const AuthInitial());
    });

    on<AuthCheckRequested>((final event, final emit) async {
      final token = await DioClient.getAuthToken();
      if (token != null && token.isNotEmpty) {
        emit(const AuthLoading());
        try {
          final response = await DioClient.instance.get('/auth/me');
          final restored = LoginResponse(
            token: token,
            user: User.fromJson(Map<String, dynamic>.from(response.data as Map)),
          );
          await _remember(restored);
          emit(AuthAuthenticated(restored));
        } on DioException catch (e) {
          if (e.response?.statusCode == 401) {
            await DioClient.clearAuthToken();
            emit(const AuthUnauthenticated('Sesi kadaluarsa, silakan login kembali.'));
          } else {
            emit(const AuthUnauthenticated('Server tidak terjangkau.'));
          }
        } catch (e) {
          emit(AuthUnauthenticated('Gagal memulihkan sesi: $e'));
        }
      } else {
        emit(const AuthInitial());
      }
    });
  }
}
