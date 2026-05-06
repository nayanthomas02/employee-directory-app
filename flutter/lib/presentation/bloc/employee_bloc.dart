import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/error/failures.dart';
import '../../domain/usecases/get_employees_usecase.dart';
import 'employee_event.dart';
import 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final GetEmployeesUseCase getEmployeesUseCase;

  EmployeeBloc({required this.getEmployeesUseCase})
      : super(const EmployeeInitial()) {
    on<FetchEmployeesEvent>(_onFetchEmployees);
  }

  Future<void> _onFetchEmployees(
    FetchEmployeesEvent event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(const EmployeeLoading());
    try {
      final employees = await getEmployeesUseCase();
      emit(EmployeeLoaded(employees));
    } on NetworkFailure catch (e) {
      emit(EmployeeError(message: e.message, isNetworkError: true));
    } on ServerFailure catch (e) {
      emit(EmployeeError(message: e.message, isNetworkError: false));
    } catch (e) {
      emit(EmployeeError(
        message: 'An unexpected error occurred. Please try again.',
        isNetworkError: false,
      ));
    }
  }
}
