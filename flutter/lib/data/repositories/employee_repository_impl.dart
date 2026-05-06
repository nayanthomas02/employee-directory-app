import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/employee.dart';
import '../../domain/repositories/employee_repository.dart';
import '../datasources/employee_remote_data_source.dart';

/// Concrete implementation of [EmployeeRepository].
/// Maps data-layer exceptions to domain-layer failures.
class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeRemoteDataSource remoteDataSource;

  const EmployeeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Employee>> getEmployees() async {
    try {
      final models = await remoteDataSource.getEmployees();
      return models;
    } on NetworkException catch (e) {
      throw NetworkFailure(e.message);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }
}
