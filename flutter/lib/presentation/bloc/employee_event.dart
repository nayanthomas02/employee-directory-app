import 'package:equatable/equatable.dart';

abstract class EmployeeEvent extends Equatable {
  const EmployeeEvent();

  @override
  List<Object?> get props => [];
}

/// Triggers the employee list fetch.
class FetchEmployeesEvent extends EmployeeEvent {
  const FetchEmployeesEvent();
}
