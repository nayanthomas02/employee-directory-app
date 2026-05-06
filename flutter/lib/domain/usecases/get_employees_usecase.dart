import '../entities/employee.dart';
import '../repositories/employee_repository.dart';

/// Use Case: Fetches the employee list.
/// Follows Single Responsibility and Dependency Inversion Principles.
class GetEmployeesUseCase {
  final EmployeeRepository repository;

  const GetEmployeesUseCase(this.repository);

  Future<List<Employee>> call() => repository.getEmployees();
}
