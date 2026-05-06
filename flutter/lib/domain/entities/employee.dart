import 'package:equatable/equatable.dart';

class Employee extends Equatable {
  final int id;
  final String name;
  final int isActive;
  final int yearsOfExperience;

  const Employee({
    required this.id,
    required this.name,
    required this.isActive,
    required this.yearsOfExperience,
  });

  /// An employee is "Flagged" ONLY if they are active AND have > 5 years of experience.
  bool get isFlagged => isActive == 1 && yearsOfExperience > 5;

  @override
  List<Object?> get props => [id, name, isActive, yearsOfExperience];
}
