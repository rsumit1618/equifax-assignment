import 'package:equifax_assignment/features/auth/domain/entities/user_profile_sub_entities.dart';

class UserProfileEntity {
  final PersonalDetailsEntity personal;
  final EducationDetailsEntity education;
  final WorkDetailsEntity work;
  final AddressDetailsEntity address;
  final AccountCredentialsEntity credentials;

  String get firstName => personal.firstName;
  String get lastName => personal.lastName;
  String get email => personal.email;
  String get gender => personal.gender;
  String get primaryPhone => personal.primaryPhone;
  String get secondaryPhone => personal.secondaryPhone;
  String get dob => personal.dob;
  String get fullName => personal.fullName;

  String get highestDegree => education.highestDegree;
  String get institution => education.institution;
  String get passYear => education.passYear;

  String get occupation => work.occupation;
  String get experienceYears => work.experienceYears;

  String get streetAddress => address.streetAddress;
  String get landmark => address.landmark;
  String get city => address.city;
  String get state => address.state;
  String get zipCode => address.zipCode;
  String get country => address.country;

  String get loginId => credentials.loginId;
  String get password => credentials.password;

  const UserProfileEntity({
    this.personal = const PersonalDetailsEntity(),
    this.education = const EducationDetailsEntity(),
    this.work = const WorkDetailsEntity(),
    this.address = const AddressDetailsEntity(),
    this.credentials = const AccountCredentialsEntity(),
  });

  factory UserProfileEntity.empty() => const UserProfileEntity();

  UserProfileEntity copyWith({
    PersonalDetailsEntity? personal,
    EducationDetailsEntity? education,
    WorkDetailsEntity? work,
    AddressDetailsEntity? address,
    AccountCredentialsEntity? credentials,
    String? firstName, String? lastName, String? email, String? gender,
    String? primaryPhone, String? secondaryPhone, String? dob,
    String? highestDegree, String? institution, String? passYear,
    String? occupation, String? experienceYears,
    String? streetAddress, String? landmark, String? city, String? state, String? zipCode, String? country,
    String? loginId, String? password,
  }) {
    return UserProfileEntity(
      personal: personal ?? PersonalDetailsEntity(
        firstName: firstName ?? this.firstName, lastName: lastName ?? this.lastName,
        email: email ?? this.email, gender: gender ?? this.gender,
        primaryPhone: primaryPhone ?? this.primaryPhone, secondaryPhone: secondaryPhone ?? this.secondaryPhone,
        dob: dob ?? this.dob,
      ),
      education: education ?? EducationDetailsEntity(
        highestDegree: highestDegree ?? this.highestDegree, institution: institution ?? this.institution,
        passYear: passYear ?? this.passYear,
      ),
      work: work ?? WorkDetailsEntity(
        occupation: occupation ?? this.occupation, experienceYears: experienceYears ?? this.experienceYears,
      ),
      address: address ?? AddressDetailsEntity(
        streetAddress: streetAddress ?? this.streetAddress, landmark: landmark ?? this.landmark,
        city: city ?? this.city, state: state ?? this.state, zipCode: zipCode ?? this.zipCode, country: country ?? this.country,
      ),
      credentials: credentials ?? AccountCredentialsEntity(
        loginId: loginId ?? this.loginId, password: password ?? this.password,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'personal': personal.toJson(), 'education': education.toJson(),
        'work': work.toJson(), 'address': address.toJson(),
        'credentials': credentials.toJson(),
        'firstName': firstName, 'lastName': lastName, 'fullName': fullName,
        'email': email, 'gender': gender, 'primaryPhone': primaryPhone,
        'secondaryPhone': secondaryPhone, 'dob': dob, 'highestDegree': highestDegree,
        'institution': institution, 'passYear': passYear, 'occupation': occupation,
        'experienceYears': experienceYears, 'streetAddress': streetAddress,
        'landmark': landmark, 'city': city, 'state': state, 'zipCode': zipCode,
        'country': country, 'loginId': loginId, 'password': password,
      };

  factory UserProfileEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) return UserProfileEntity.empty();
    final pMap = json['personal'] as Map<String, dynamic>? ?? json;
    final eMap = json['education'] as Map<String, dynamic>? ?? json;
    final wMap = json['work'] as Map<String, dynamic>? ?? json;
    final aMap = json['address'] as Map<String, dynamic>? ?? json;
    final cMap = json['credentials'] as Map<String, dynamic>? ?? json;

    return UserProfileEntity(
      personal: PersonalDetailsEntity.fromJson(pMap),
      education: EducationDetailsEntity.fromJson(eMap),
      work: WorkDetailsEntity.fromJson(wMap),
      address: AddressDetailsEntity.fromJson(aMap),
      credentials: AccountCredentialsEntity.fromJson(cMap),
    );
  }
}
