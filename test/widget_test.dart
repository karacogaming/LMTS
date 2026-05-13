import 'package:flutter_test/flutter_test.dart';
import 'package:lmts_command_center/models/app_user.dart';

void main() {
  test('AppUser stores command center profile fields', () {
    const user = AppUser(
      uid: 'uid-1',
      displayName: 'Test Pilot',
      email: 'pilot@example.com',
      role: 'member',
    );

    expect(user.displayName, 'Test Pilot');
    expect(user.role, 'member');
    expect(user.gameplayRoles, isEmpty);
  });
}
