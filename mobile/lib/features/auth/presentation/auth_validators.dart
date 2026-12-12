import '../../../core/l10n/l10n.dart';

/// Same limits as the backend's validation, checked early so the user gets instant feedback.
class AuthValidators {
  const AuthValidators(this.l10n);

  final AppLocalizations l10n;
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  String? required(String? value) => (value == null || value.trim().isEmpty) ? l10n.validationRequired : null;

  String? email(String? value) {
    if (value == null || value.trim().isEmpty) return l10n.validationRequired;
    return _emailPattern.hasMatch(value.trim()) ? null : l10n.validationEmail;
  }

  String? newPassword(String? value) => (value == null || value.length < 8) ? l10n.validationPasswordLength : null;
}
