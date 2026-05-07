import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/entities/employee.dart';
import 'employee_detail_dialog.dart';

/// A single employee card widget.
/// Wrapped in RepaintBoundary for list rendering performance.
class EmployeeListItem extends StatelessWidget {
  final Employee employee;

  const EmployeeListItem({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: GestureDetector(
        onTap: () => showEmployeeDetailDialog(context, employee),
        child: _EmployeeCard(employee: employee),
      ),
    );
  }
}

class _EmployeeCard extends StatelessWidget {
  final Employee employee;

  const _EmployeeCard({required this.employee});

  static const _accentGreen = Color(0xFF4CAF50);

  @override
  Widget build(BuildContext context) {
    final isFlagged = employee.isFlagged;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 84,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            decoration: BoxDecoration(
              // Glassmorphic semi-transparent fill
              color: isFlagged
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.08)
                  : Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isFlagged
                    ? _accentGreen.withValues(alpha: 0.3)
                    : Colors.white.withValues(alpha: 0.1),
                width: 1.0,
              ),
            ),
            child: Row(
              children: [
                // Left accent bar for flagged
                if (isFlagged)
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(18),
                        bottomLeft: Radius.circular(18),
                      ),
                      color: _accentGreen,
                    ),
                  ),

                // Content
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: isFlagged ? 12 : 16,
                      right: 16,
                      top: 12,
                      bottom: 12,
                    ),
                    child: Row(
                      children: [
                        _buildAvatar(isFlagged),
                        const SizedBox(width: 14),
                        Expanded(child: _buildInfo(isFlagged)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(bool isFlagged) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isFlagged
            ? _accentGreen.withValues(alpha: 0.3)
            : Colors.white.withValues(alpha: 0.15),
        border: Border.all(
          color: isFlagged
              ? _accentGreen.withValues(alpha: 0.7)
              : Colors.white.withValues(alpha: 0.4),
          width: 1.5,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        employee.name.isNotEmpty ? employee.name[0].toUpperCase() : '?',
        style: GoogleFonts.sora(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildInfo(bool isFlagged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          employee.name,
          style: GoogleFonts.sora(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: Colors.white,
          ),
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            _buildChip(
              icon: Icons.work_outline_rounded,
              label: '${employee.yearsOfExperience} yrs exp',
              color: isFlagged ? _accentGreen : const Color(0xFF90CAF9),
            ),
            _buildChip(
              icon: employee.isActive == 1
                  ? Icons.check_circle_outline_rounded
                  : Icons.cancel_outlined,
              label: employee.isActive == 1 ? 'Active' : 'Inactive',
              color: employee.isActive == 1
                  ? const Color(0xFF69F0AE)
                  : const Color(0xFFEF9A9A),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 3),
          Text(
            label,
            style: GoogleFonts.sora(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
