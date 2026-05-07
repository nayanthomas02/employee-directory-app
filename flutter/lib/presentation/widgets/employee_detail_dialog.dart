import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/entities/employee.dart';

/// Shows a glassmorphic detail dialog for [employee].
/// If the employee isFlagged (active + >5 yrs exp) the dialog border glows
/// green and a "Flagged" badge is displayed.
void showEmployeeDetailDialog(BuildContext context, Employee employee) {
  showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.55),
    builder: (_) => _EmployeeDetailDialog(employee: employee),
  );
}

class _EmployeeDetailDialog extends StatefulWidget {
  final Employee employee;
  const _EmployeeDetailDialog({required this.employee});

  @override
  State<_EmployeeDetailDialog> createState() => _EmployeeDetailDialogState();
}

class _EmployeeDetailDialogState extends State<_EmployeeDetailDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  static const _green = Color(0xFF4CAF50);
  static const _greenGlow = Color(0xFF69F0AE);
  static const _blue = Color(0xFF90CAF9);

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    _scaleAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack);
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final emp = widget.employee;
    final flagged = emp.isFlagged;

    return FadeTransition(
      opacity: _fadeAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: _buildContent(emp, flagged),
        ),
      ),
    );
  }

  Widget _buildContent(Employee emp, bool flagged) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: flagged
                ? _green.withValues(alpha: 0.06)
                : Colors.white.withValues(alpha: 0.06),
            border: Border.all(
              color: flagged
                  ? _greenGlow.withValues(alpha: 0.70)
                  : Colors.white.withValues(alpha: 0.15),
              width: flagged ? 2.0 : 1.2,
            ),
            boxShadow: flagged
                ? [
                    BoxShadow(
                      color: _green.withValues(alpha: 0.35),
                      blurRadius: 28,
                      spreadRadius: 2,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 20,
                    ),
                  ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(emp, flagged),
              _buildDivider(flagged),
              _buildDetails(emp, flagged),
              _buildCloseButton(flagged),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Header ────────────────────────────────────────────────────────────────

  Widget _buildHeader(Employee emp, bool flagged) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
      child: Column(
        children: [
          // Avatar
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: flagged
                      ? _green.withValues(alpha: 0.25)
                      : Colors.white.withValues(alpha: 0.12),
                  border: Border.all(
                    color: flagged
                        ? _greenGlow.withValues(alpha: 0.8)
                        : Colors.white.withValues(alpha: 0.4),
                    width: 2,
                  ),
                  boxShadow: flagged
                      ? [
                          BoxShadow(
                            color: _green.withValues(alpha: 0.4),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ]
                      : [],
                ),
                alignment: Alignment.center,
                child: Text(
                  emp.name.isNotEmpty ? emp.name[0].toUpperCase() : '?',
                  style: GoogleFonts.sora(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // "Flagged" badge
              if (flagged)
                Positioned(
                  bottom: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _green,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: _green.withValues(alpha: 0.55),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.flag_rounded,
                          size: 11,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'Flagged',
                          style: GoogleFonts.sora(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Name
          Text(
            emp.name,
            textAlign: TextAlign.center,
            style: GoogleFonts.sora(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 6),

          // Employee ID chip
          _chip(
            icon: Icons.badge_outlined,
            label: 'ID #${emp.id}',
            color: _blue,
          ),
        ],
      ),
    );
  }

  // ─── Divider ───────────────────────────────────────────────────────────────

  Widget _buildDivider(bool flagged) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            (flagged ? _greenGlow : Colors.white).withValues(alpha: 0.25),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  // ─── Details ───────────────────────────────────────────────────────────────

  Widget _buildDetails(Employee emp, bool flagged) {
    final activeColor =
        emp.isActive == 1 ? const Color(0xFF69F0AE) : const Color(0xFFEF9A9A);
    final expColor = flagged ? _greenGlow : _blue;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
      child: Column(
        children: [
          _detailRow(
            icon: Icons.toggle_on_rounded,
            label: 'Status',
            value: emp.isActive == 1 ? 'Active' : 'Inactive',
            valueColor: activeColor,
            trailing: _chip(
              icon: emp.isActive == 1
                  ? Icons.check_circle_outline_rounded
                  : Icons.cancel_outlined,
              label: emp.isActive == 1 ? 'Active' : 'Inactive',
              color: activeColor,
            ),
          ),
          const SizedBox(height: 14),
          _detailRow(
            icon: Icons.work_history_rounded,
            label: 'Experience',
            value: '${emp.yearsOfExperience} years',
            valueColor: expColor,
            trailing: _chip(
              icon: Icons.workspace_premium_rounded,
              label: '${emp.yearsOfExperience} yrs',
              color: expColor,
            ),
          ),
          const SizedBox(height: 14),

          // Flagged explanation row — only for flagged employees
          if (flagged) ...[
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: _green.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _greenGlow.withValues(alpha: 0.35),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      color: _greenGlow, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'This employee is flagged — active with more than 5 years of experience.',
                      style: GoogleFonts.sora(
                        color: _greenGlow,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ─── Close Button ──────────────────────────────────────────────────────────

  Widget _buildCloseButton(bool flagged) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: SizedBox(
        width: double.infinity,
        child: TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: flagged
                    ? _greenGlow.withValues(alpha: 0.45)
                    : Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            backgroundColor: flagged
                ? _green.withValues(alpha: 0.12)
                : Colors.white.withValues(alpha: 0.06),
            foregroundColor: flagged ? _greenGlow : Colors.white70,
          ),
          child: Text(
            'Close',
            style: GoogleFonts.sora(
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  // ─── Helpers ───────────────────────────────────────────────────────────────

  Widget _detailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color valueColor,
    required Widget trailing,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.white38, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.sora(
                  color: Colors.white38,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.sora(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        trailing,
      ],
    );
  }

  Widget _chip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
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
