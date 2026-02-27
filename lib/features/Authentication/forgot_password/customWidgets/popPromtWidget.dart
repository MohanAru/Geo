import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/Authentication/forgot_password/customWidgets/supprotersModels/supportModels.dart';

class PasswordPopupHelper extends ConsumerWidget {
  final FocusNode focusNode;

  const PasswordPopupHelper({required this.focusNode, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final validation = ref.watch(passwordValidatorProvider);

    if (!focusNode.hasFocus || validation.isValid) return const SizedBox();

    List<_RuleItem> rules = [
      _RuleItem("At least 8 characters", validation.hasMinLength),
      _RuleItem("One lowercase letter", validation.hasLowercase),
      _RuleItem("One uppercase letter", validation.hasUppercase),
      _RuleItem("One number", validation.hasNumber),
      _RuleItem("One special character", validation.hasSpecial),
    ];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 12,
            color: Colors.black.withOpacity(0.08),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: rules
            .where((rule) => !rule.passed) // show only failed rules
            .map(
              (rule) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(rule.label)),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _RuleItem {
  final String label;
  final bool passed;

  _RuleItem(this.label, this.passed);
}
