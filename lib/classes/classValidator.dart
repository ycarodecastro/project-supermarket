class Validator {
  static String? requiredField(
    String? value, {
    String fieldName = "Campo",
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName é obrigatório';
    }
    return null;
  }

  static String? email(String? value) {
    final required = requiredField(value, fieldName: "Email");
    if (required != null) return required;

    final emailRegex =
        RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$');

    if (!emailRegex.hasMatch(value!)) {
      return 'Email inválido';
    }
    return null;
  }

  static String? password(
    String? value, {
    int minLength = 6,
  }) {
    final required = requiredField(value, fieldName: "Senha");
    if (required != null) return required;

    return null;
  }

  static String? number(
    String? value, {
    String fieldName = "Número",
    int? minLength,
    int? maxLength,
  }) {
    final required = requiredField(value, fieldName: fieldName);
    if (required != null) return required;

    final numberRegex = RegExp(r'^\d+$');
    if (!numberRegex.hasMatch(value!)) {
      return 'Digite apenas números';
    }

    if (minLength != null && value.length < minLength) {
      return '$fieldName deve ter no mínimo $minLength dígitos';
    }

    if (maxLength != null && value.length > maxLength) {
      return '$fieldName deve ter no máximo $maxLength dígitos';
    }

    return null;
  }

  static String? confirmPassword(
    String? value,
    String password, {
    String fieldName = "Confirmação de senha",
  }) {
    final required = requiredField(value, fieldName: fieldName);
    if (required != null) return required;

    if (value != password) {
      return 'As senhas não coincidem';
    }
    return null;
  }
}
