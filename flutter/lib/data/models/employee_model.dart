import '../../domain/entities/employee.dart';

/// Data model that extends the domain entity.
/// Responsible for JSON serialization/deserialization.
class EmployeeModel extends Employee {
  const EmployeeModel({
    required super.id,
    required super.name,
    required super.isActive,
    required super.yearsOfExperience,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      id: json['id'] as int,
      name: json['name'] as String,
      isActive: json['is_active'] as int,
      yearsOfExperience: json['years_of_experience'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'is_active': isActive,
        'years_of_experience': yearsOfExperience,
      };
}
