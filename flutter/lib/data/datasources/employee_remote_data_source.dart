import 'package:dio/dio.dart';

import '../../core/constants/app_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/employee_model.dart';

/// Contract for the remote data source.
abstract class EmployeeRemoteDataSource {
  Future<List<EmployeeModel>> getEmployees();
}

/// Implementation using Dio.
class EmployeeRemoteDataSourceImpl implements EmployeeRemoteDataSource {
  final Dio _dio;

  EmployeeRemoteDataSourceImpl(this._dio);

  @override
  Future<List<EmployeeModel>> getEmployees() async {
    try {
      final response = await _dio.get(
        '${AppConstants.baseUrl}${AppConstants.employeesEndpoint}',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data
            .map((json) => EmployeeModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          message: 'Unexpected status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.unknown) {
        throw NetworkException(
          message: 'No Internet Connection. Please check your network.',
        );
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(message: 'Connection timed out. Server may be down.');
      } else if (e.response != null) {
        throw ServerException(
          message:
              'Server error ${e.response!.statusCode}: ${e.response!.statusMessage}',
        );
      } else {
        throw NetworkException(message: 'Could not reach the server.');
      }
    }
  }
}
