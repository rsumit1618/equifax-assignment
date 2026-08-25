import 'package:flutter_test/flutter_test.dart';
import 'package:equifax_assignment/core/utils/date_utils.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_sub_entities.dart';

void main() {
  group('AppDateUtils Tests', () {
    test('calculateAge correctly calculates age from DateTime', () {
      final dob = DateTime(1995, 5, 20);
      final age = AppDateUtils.calculateAge(dob);
      expect(age, equals(31));
    });

    test('calculateAgeFromFormattedString parses "20 May 1995" correctly', () {
      final age = AppDateUtils.calculateAgeFromFormattedString('20 May 1995');
      expect(age, equals(31));
    });

    test('formatDisplayDate formats DateTime into "15 Jan 2000"', () {
      final date = DateTime(2000, 1, 15);
      expect(AppDateUtils.formatDisplayDate(date), equals('15 Jan 2000'));
    });
  });

  group('StringExtensions Tests', () {
    test('isNotNullOrEmpty returns true for non-empty string', () {
      expect('Hello'.isNotNullOrEmpty, isTrue);
      expect('   '.isNotNullOrEmpty, isFalse);
      expect(''.isNotNullOrEmpty, isFalse);
    });

    test('isValidEmail validates email formats correctly', () {
      expect('user@example.com'.isValidEmail, isTrue);
      expect('invalid-email'.isValidEmail, isFalse);
      expect('user@example.com'.validateEmail(), isNull);
      expect('invalid-email'.validateEmail(), contains('valid email'));
    });

    test('validateName validates min 3, max 50, single spaces, letters only', () {
      expect('John'.validateName('First Name'), isNull);
      expect('Jo'.validateName('First Name'), contains('more than 2 characters'));
      expect('John  Doe'.validateName('First Name'), contains('consecutive spaces'));
      expect('John123'.validateName('First Name'), contains('letters and single spaces'));
    });

    test('validateMobileNumber requires exactly 10 digits', () {
      expect('9876543210'.validateMobileNumber('Mobile'), isNull);
      expect('987654'.validateMobileNumber('Mobile'), contains('exactly 10 digits'));
      expect('987654321012'.validateMobileNumber('Mobile'), contains('exactly 10 digits'));
    });
  });

  group('UserProfileEntity Clean Domain Model Tests', () {
    test('UserProfileEntity handles JSON serialization and deserialization', () {
      final entity = UserProfileEntity(
        personal: const PersonalDetailsEntity(
          firstName: 'John',
          lastName: 'Doe',
          email: 'john.doe@example.com',
          gender: 'Male',
          primaryPhone: '+91 9876543210',
          secondaryPhone: '',
          dob: '15 Jan 1995',
        ),
        education: const EducationDetailsEntity(
          highestDegree: 'Bachelor of Technology',
          institution: 'IIT Bombay',
          passYear: '2017',
        ),
        work: const WorkDetailsEntity(
          occupation: 'Software Engineer',
          experienceYears: '5 Years',
        ),
        address: const AddressDetailsEntity(
          streetAddress: '123 Tech Park',
          landmark: 'Near Station',
          city: 'Bengaluru',
          state: 'Karnataka',
          zipCode: '560001',
          country: 'India',
        ),
        credentials: const AccountCredentialsEntity(
          loginId: 'EMP-1001',
          password: 'Password@123',
        ),
      );

      final json = entity.toJson();
      final restored = UserProfileEntity.fromJson(json);

      expect(restored.fullName, equals('John Doe'));
      expect(restored.email, equals('john.doe@example.com'));
      expect(restored.highestDegree, equals('Bachelor of Technology'));
      expect(restored.institution, equals('IIT Bombay'));
      expect(restored.zipCode, equals('560001'));
      expect(restored.credentials.loginId, equals('EMP-1001'));
    });
  });
}
