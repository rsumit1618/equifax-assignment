class PersonalDetailsEntity {
  final String firstName;
  final String lastName;
  final String email;
  final String gender;
  final String primaryPhone;
  final String secondaryPhone;
  final String dob;

  String get fullName => '$firstName $lastName'.trim();

  const PersonalDetailsEntity({
    this.firstName = '',
    this.lastName = '',
    this.email = '',
    this.gender = '',
    this.primaryPhone = '',
    this.secondaryPhone = '',
    this.dob = '',
  });

  factory PersonalDetailsEntity.empty() => const PersonalDetailsEntity();

  Map<String, dynamic> toJson() => {
        'firstName': firstName, 'lastName': lastName, 'email': email,
        'gender': gender, 'primaryPhone': primaryPhone, 'secondaryPhone': secondaryPhone,
        'dob': dob, 'fullName': fullName,
      };

  factory PersonalDetailsEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) return PersonalDetailsEntity.empty();
    return PersonalDetailsEntity(
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      primaryPhone: json['primaryPhone'] as String? ?? (json['phone'] as String? ?? ''),
      secondaryPhone: json['secondaryPhone'] as String? ?? '',
      dob: json['dob'] as String? ?? '',
    );
  }
}

class EducationDetailsEntity {
  final String highestDegree;
  final String institution;
  final String passYear;

  const EducationDetailsEntity({this.highestDegree = '', this.institution = '', this.passYear = ''});

  factory EducationDetailsEntity.empty() => const EducationDetailsEntity();

  Map<String, dynamic> toJson() => {'highestDegree': highestDegree, 'institution': institution, 'passYear': passYear};

  factory EducationDetailsEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) return EducationDetailsEntity.empty();
    return EducationDetailsEntity(
      highestDegree: json['highestDegree'] as String? ?? '',
      institution: json['institution'] as String? ?? '',
      passYear: json['passYear'] as String? ?? '',
    );
  }
}

class WorkDetailsEntity {
  final String occupation;
  final String experienceYears;

  const WorkDetailsEntity({this.occupation = '', this.experienceYears = ''});

  factory WorkDetailsEntity.empty() => const WorkDetailsEntity();

  Map<String, dynamic> toJson() => {'occupation': occupation, 'experienceYears': experienceYears};

  factory WorkDetailsEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) return WorkDetailsEntity.empty();
    return WorkDetailsEntity(
      occupation: json['occupation'] as String? ?? '',
      experienceYears: json['experienceYears'] as String? ?? '',
    );
  }
}

class AddressDetailsEntity {
  final String streetAddress;
  final String landmark;
  final String city;
  final String state;
  final String zipCode;
  final String country;

  const AddressDetailsEntity({
    this.streetAddress = '', this.landmark = '', this.city = '',
    this.state = '', this.zipCode = '', this.country = 'India',
  });

  factory AddressDetailsEntity.empty() => const AddressDetailsEntity();

  Map<String, dynamic> toJson() => {
        'streetAddress': streetAddress, 'landmark': landmark, 'city': city,
        'state': state, 'zipCode': zipCode, 'country': country,
      };

  factory AddressDetailsEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) return AddressDetailsEntity.empty();
    return AddressDetailsEntity(
      streetAddress: json['streetAddress'] as String? ?? '',
      landmark: json['landmark'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      zipCode: json['zipCode'] as String? ?? '',
      country: json['country'] as String? ?? 'India',
    );
  }
}

class AccountCredentialsEntity {
  final String loginId;
  final String password;

  const AccountCredentialsEntity({this.loginId = '', this.password = ''});

  factory AccountCredentialsEntity.empty() => const AccountCredentialsEntity();

  Map<String, dynamic> toJson() => {'loginId': loginId, 'password': password};

  factory AccountCredentialsEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) return AccountCredentialsEntity.empty();
    return AccountCredentialsEntity(
      loginId: json['loginId'] as String? ?? '',
      password: json['password'] as String? ?? '',
    );
  }
}
