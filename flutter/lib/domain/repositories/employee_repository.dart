import '../entities/employee.dart';

/// Abstract contract for the employee data repository.
/// Follows the Dependency Inversion Principle (DIP).
abstract class EmployeeRepository {
  /// Fetches the list of employees from the data source.
  Future<List<Employee>> getEmployees();
}
