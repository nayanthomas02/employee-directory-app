import 'package:equatable/equatable.dart';

import '../../domain/entities/employee.dart';

abstract class EmployeeState extends Equatable {
  const EmployeeState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any event is fired.
class EmployeeInitial extends EmployeeState {
  const EmployeeInitial();
}

/// State while the API call is in progress.
class EmployeeLoading extends EmployeeState {
  const EmployeeLoading();
}

/// State when employees are successfully fetched.
class EmployeeLoaded extends EmployeeState {
  final List<Employee> employees;

  const EmployeeLoaded(this.employees);

  @override
  List<Object?> get props => [employees];
}

/// State when an error occurs.
class EmployeeError extends EmployeeState {
  final String message;
  final bool isNetworkError;

  const EmployeeError({required this.message, this.isNetworkError = false});

  @override
  List<Object?> get props => [message, isNetworkError];
}
