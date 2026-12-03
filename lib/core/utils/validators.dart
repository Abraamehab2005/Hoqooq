import 'package:hoqooq/l10n/app_localizations.dart';

abstract class Validators {
  static String? email(String? value, AppLocalizations l10n) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return l10n.emailRequired;
    final isValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v);
    return isValid ? null : l10n.emailInvalid;
  }

  static String? password(String? value, AppLocalizations l10n) {
    final v = value ?? '';
    if (v.isEmpty) return l10n.passwordRequired;
    return v.length < 6 ? l10n.passwordTooShort : null;
  }

  static String? name(String? value, AppLocalizations l10n) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return l10n.nameRequired;
    return v.length < 2 ? l10n.nameTooShort : null;
  }

  static String? newPassword(String? value, AppLocalizations l10n) {
    final v = value ?? '';
    if (v.isEmpty) return l10n.passwordRequired;
    final hasLetter = RegExp(r'[A-Za-z\u0600-\u06FF]').hasMatch(v);
    final hasDigit = RegExp(r'\d').hasMatch(v);
    return (v.length < 8 || !hasLetter || !hasDigit) ? l10n.passwordWeak : null;
  }

  static String? confirmPassword(
    String? value,
    String original,
    AppLocalizations l10n,
  ) {
    if ((value ?? '').isEmpty) return l10n.confirmPasswordRequired;
    return value == original ? null : l10n.passwordsDontMatch;
  }
}
