import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'data/datasources/employee_remote_data_source.dart';
import 'data/repositories/employee_repository_impl.dart';
import 'domain/usecases/get_employees_usecase.dart';
import 'presentation/bloc/employee_bloc.dart';
import 'presentation/bloc/employee_event.dart';
import 'presentation/pages/employee_list_page.dart';

void main() {
  runApp(const EmployeeApp());
}

class EmployeeApp extends StatelessWidget {
  const EmployeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency wiring (manual DI)
    final dio = Dio();
    final remoteDataSource = EmployeeRemoteDataSourceImpl(dio);
    final repository = EmployeeRepositoryImpl(remoteDataSource);
    final getEmployeesUseCase = GetEmployeesUseCase(repository);

    return BlocProvider(
      create: (_) => EmployeeBloc(getEmployeesUseCase: getEmployeesUseCase)
        ..add(const FetchEmployeesEvent()),
      child: MaterialApp(
        title: 'Employee Directory',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF3949AB),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          textTheme: GoogleFonts.soraTextTheme(),
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        home: const EmployeeListPage(),
      ),
    );
  }
}
