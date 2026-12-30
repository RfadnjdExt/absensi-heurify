import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/auth_model.dart';

void main() {
  group('LoginRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = const LoginRequest(
        employeeId: 'EMP001',
        password: 'secret123',
      );

      final json = request.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['password'], 'secret123');

      final deserialized = LoginRequest.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.password, 'secret123');
    });
  });

  group('User', () {
    test('should serialize and deserialize correctly', () {
      final user = User(
        id: '1',
        employeeId: 'EMP001',
        email: 'budi@heurify.com',
        fullName: 'Budi Santoso',
        role: 'karyawan',
        department: 'Engineering',
        avatarUrl: null,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      final json = user.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['fullName'], 'Budi Santoso');

      final deserialized = User.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.fullName, 'Budi Santoso');
    });
  });

  group('LoginResponse', () {
    test('should serialize and deserialize correctly', () {
      final response = LoginResponse(
        token: 'abc123token',
        user: User(
          id: '1',
          employeeId: 'EMP001',
          email: 'budi@heurify.com',
          fullName: 'Budi Santoso',
          role: 'karyawan',
          department: 'Engineering',
          avatarUrl: null,
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 1),
        ),
      );

      final json = response.toJson();
      expect(json['token'], 'abc123token');
      expect((json['user'] as User).toJson()['employeeId'], 'EMP001');
    });
  });
}
