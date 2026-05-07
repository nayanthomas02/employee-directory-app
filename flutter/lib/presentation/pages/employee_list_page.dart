import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/employee_bloc.dart';
import '../bloc/employee_event.dart';
import '../bloc/employee_state.dart';
import '../widgets/employee_list_item.dart';

class EmployeeListPage extends StatelessWidget {
  const EmployeeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B4B),
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D1B4B), Color(0xFF1A3A6B), Color(0xFF0F4B3B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<EmployeeBloc, EmployeeState>(
            builder: (context, state) {
              if (state is EmployeeLoading) {
                return _buildLoading();
              } else if (state is EmployeeLoaded) {
                return _buildEmployeeList(context, state);
              } else if (state is EmployeeError) {
                return _buildError(context, state);
              }
              // EmployeeInitial
              return _buildInitial(context);
            },
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              border: Border(
                bottom: BorderSide(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ),
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Employee Directory',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          Text(
            'Manage your team',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
      actions: [
        Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.sync_rounded, color: Colors.white),
            tooltip: 'Refresh',
            onPressed: () {
              context.read<EmployeeBloc>().add(const FetchEmployeesEvent());
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 56,
            height: 56,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF3949AB)),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Fetching employees...',
            style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildInitial(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline_rounded,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          const Text(
            'No data yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap the button below to load employees',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.read<EmployeeBloc>().add(const FetchEmployeesEvent());
            },
            icon: const Icon(Icons.download_rounded),
            label: const Text('Load Employees'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3949AB),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeeList(BuildContext context, EmployeeLoaded state) {
    if (state.employees.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_rounded, size: 80, color: Colors.white54),
            const SizedBox(height: 16),
            const Text(
              'No employees found',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      );
    }

    return _EmployeeListContent(employees: state.employees);
  }

  Widget _buildError(BuildContext context, EmployeeError state) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: state.isNetworkError
                    ? const Color(0xFFFFF3E0)
                    : const Color(0xFFFFEBEE),
                shape: BoxShape.circle,
              ),
              child: Icon(
                state.isNetworkError
                    ? Icons.wifi_off_rounded
                    : Icons.cloud_off_rounded,
                size: 44,
                color: state.isNetworkError
                    ? const Color(0xFFE65100)
                    : const Color(0xFFB71C1C),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              state.isNetworkError ? 'No Internet' : 'Server Error',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: state.isNetworkError
                    ? const Color(0xFFE65100)
                    : const Color(0xFFB71C1C),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              state.message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                context.read<EmployeeBloc>().add(const FetchEmployeesEvent());
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3949AB),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _FilterType { total, flagged, unflagged }

class _EmployeeListContent extends StatefulWidget {
  final List<dynamic> employees;
  const _EmployeeListContent({required this.employees});

  @override
  State<_EmployeeListContent> createState() => _EmployeeListContentState();
}

class _EmployeeListContentState extends State<_EmployeeListContent> {
  _FilterType _selectedFilter = _FilterType.total;

  @override
  Widget build(BuildContext context) {
    final total = widget.employees.length;
    final flaggedCount = widget.employees
        .where((e) => e.isFlagged == true)
        .length;
    final unflaggedCount = total - flaggedCount;

    final filteredEmployees = widget.employees.where((e) {
      if (_selectedFilter == _FilterType.flagged) return e.isFlagged == true;
      if (_selectedFilter == _FilterType.unflagged) return e.isFlagged == false;
      return true;
    }).toList();

    return Column(
      children: [
        _buildSummaryBanner(total, flaggedCount, unflaggedCount),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 24),
            itemCount: filteredEmployees.length,
            itemBuilder: (context, index) {
              return EmployeeListItem(employee: filteredEmployees[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryBanner(int total, int flagged, int unflagged) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _summaryItem(
                    icon: Icons.people_alt_rounded,
                    label: 'Total',
                    value: '$total',
                    color: const Color(0xFF90CAF9),
                    type: _FilterType.total,
                  ),
                  const SizedBox(width: 8),
                  _summaryItem(
                    icon: Icons.flag_rounded,
                    label: 'Flagged',
                    value: '$flagged',
                    color: const Color(0xFF69F0AE),
                    type: _FilterType.flagged,
                  ),
                  const SizedBox(width: 8),
                  _summaryItem(
                    icon: Icons.person_off_rounded,
                    label: 'Unflagged',
                    value: '$unflagged',
                    color: const Color(0xFFCE93D8),
                    type: _FilterType.unflagged,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required _FilterType type,
  }) {
    final isSelected = _selectedFilter == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = type;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? color.withValues(alpha: 0.4)
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white60,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
