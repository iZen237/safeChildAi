/// Classe contenant les validateurs de formulaires
class AppValidators {
  // Expression régulière pour valider un email
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  // Expression régulière pour valider un numéro camerounais
  // Accepte: +237xxxxxxxxx, 237xxxxxxxxx, 6xxxxxxxxx, 7xxxxxxxxx, 5xxxxxxxxx
  static final RegExp _phoneRegex = RegExp(
    r'^(\+237|237|6|7|5)[0-9]{8,9}$',
  );

  // Expression régulière pour valider un mot de passe fort
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  /// Valide une adresse email
  /// Retourne null si valide, sinon retourne le message d'erreur
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'L\'email est obligatoire';
    }

    if (!_emailRegex.hasMatch(email)) {
      return 'Veuillez entrer une adresse email valide';
    }

    return null;
  }

  /// Valide un mot de passe
  /// Exigences:
  /// - Au moins 8 caractères
  /// - Au moins une majuscule
  /// - Au moins une minuscule
  /// - Au moins un chiffre
  /// - Au moins un caractère spécial (@$!%*?&)
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Le mot de passe est obligatoire';
    }

    if (password.length < 8) {
      return 'Le mot de passe doit contenir au moins 8 caractères';
    }

    if (!password.contains(RegExp(r'[A-Z]'))) {
      return 'Le mot de passe doit contenir une majuscule';
    }

    if (!password.contains(RegExp(r'[a-z]'))) {
      return 'Le mot de passe doit contenir une minuscule';
    }

    if (!password.contains(RegExp(r'\d'))) {
      return 'Le mot de passe doit contenir un chiffre';
    }

    if (!password.contains(RegExp(r'[@$!%*?&]'))) {
      return 'Le mot de passe doit contenir un caractère spécial (@\$!%*?&)';
    }

    return null;
  }

  /// Valide un mot de passe simple (au moins 6 caractères)
  static String? validatePasswordSimple(String? password) {
    if (password == null || password.isEmpty) {
      return 'Le mot de passe est obligatoire';
    }

    if (password.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères';
    }

    return null;
  }

  /// Valide la confirmation du mot de passe
  /// [password] - Le mot de passe original
  /// [confirmPassword] - La confirmation du mot de passe
  static String? validatePasswordConfirm(
    String? password,
    String? confirmPassword,
  ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Veuillez confirmer votre mot de passe';
    }

    if (password != confirmPassword) {
      return 'Les mots de passe ne correspondent pas';
    }

    return null;
  }

  /// Valide un numéro de téléphone camerounais
  /// Accepte les formats:
  /// - +237xxxxxxxxx
  /// - 237xxxxxxxxx
  /// - 6xxxxxxxxx
  /// - 7xxxxxxxxx
  /// - 5xxxxxxxxx
  static String? validatePhone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'Le numéro de téléphone est obligatoire';
    }

    // Enlever les espaces et tirets
    final cleaned = phone.replaceAll(RegExp(r'[\s\-]'), '');

    if (!_phoneRegex.hasMatch(cleaned)) {
      return 'Veuillez entrer un numéro camerounais valide';
    }

    return null;
  }

  /// Valide un nom complet
  static String? validateFullName(String? fullName) {
    if (fullName == null || fullName.isEmpty) {
      return 'Le nom complet est obligatoire';
    }

    if (fullName.length < 3) {
      return 'Le nom doit contenir au moins 3 caractères';
    }

    if (!fullName.contains(' ')) {
      return 'Veuillez entrer un nom et un prénom';
    }

    return null;
  }

  /// Valide un nom
  static String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Le nom est obligatoire';
    }

    if (name.length < 2) {
      return 'Le nom doit contenir au moins 2 caractères';
    }

    return null;
  }

  /// Valide un âge
  /// [age] - L'âge en tant que string
  static String? validateAge(String? age) {
    if (age == null || age.isEmpty) {
      return 'L\'âge est obligatoire';
    }

    final intAge = int.tryParse(age);
    if (intAge == null) {
      return 'L\'âge doit être un nombre';
    }

    if (intAge < 3) {
      return 'L\'enfant doit avoir au moins 3 ans';
    }

    if (intAge > 18) {
      return 'L\'âge de l\'enfant doit être inférieur à 18 ans';
    }

    return null;
  }

  /// Valide un ID d'appareil
  static String? validateDeviceId(String? deviceId) {
    if (deviceId == null || deviceId.isEmpty) {
      return 'L\'ID de l\'appareil est obligatoire';
    }

    if (deviceId.length < 5) {
      return 'L\'ID de l\'appareil doit être valide';
    }

    return null;
  }

  /// Valide une limite de temps d'écran
  /// [limit] - La limite en minutes
  static String? validateScreenTimeLimit(String? limit) {
    if (limit == null || limit.isEmpty) {
      return 'La limite de temps est obligatoire';
    }

    final intLimit = int.tryParse(limit);
    if (intLimit == null) {
      return 'La limite doit être un nombre';
    }

    if (intLimit < 15) {
      return 'La limite minimale est 15 minutes';
    }

    if (intLimit > 480) {
      return 'La limite maximale est 480 minutes (8 heures)';
    }

    return null;
  }

  /// Valide une URL
  static String? validateUrl(String? url) {
    if (url == null || url.isEmpty) {
      return 'L\'URL est obligatoire';
    }

    try {
      Uri.parse(url);
      if (!url.startsWith('http://') && !url.startsWith('https://')) {
        return 'L\'URL doit commencer par http:// ou https://';
      }
      return null;
    } catch (e) {
      return 'URL invalide';
    }
  }

  /// Valide un champ obligatoire
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName est obligatoire';
    }
    return null;
  }

  /// Valide la longueur minimale
  static String? validateMinLength(String? value, int minLength,
      [String? fieldName]) {
    fieldName = fieldName ?? 'Ce champ';
    if (value == null || value.isEmpty) {
      return '$fieldName est obligatoire';
    }

    if (value.length < minLength) {
      return '$fieldName doit contenir au moins $minLength caractères';
    }

    return null;
  }

  /// Valide la longueur maximale
  static String? validateMaxLength(String? value, int maxLength,
      [String? fieldName]) {
    fieldName = fieldName ?? 'Ce champ';
    if (value != null && value.length > maxLength) {
      return '$fieldName ne doit pas dépasser $maxLength caractères';
    }

    return null;
  }

  /// Valide un format spécifique avec regex
  static String? validatePattern(
    String? value,
    RegExp pattern, [
    String? fieldName,
  ]) {
    fieldName = fieldName ?? 'Ce champ';
    if (value == null || value.isEmpty) {
      return '$fieldName est obligatoire';
    }

    if (!pattern.hasMatch(value)) {
      return 'Le format de $fieldName n\'est pas valide';
    }

    return null;
  }

  /// Valide un formulaire avec plusieurs validateurs
  /// [validators] - Une map de champs et leurs validateurs
  static Map<String, String?> validateForm(
    Map<String, String?> fields,
    Map<String, String? Function(String?)> validators,
  ) {
    final errors = <String, String?>{};

    fields.forEach((fieldName, value) {
      if (validators.containsKey(fieldName)) {
        errors[fieldName] = validators[fieldName]!(value);
      }
    });

    return errors;
  }

  /// Vérifie s'il y a des erreurs dans le formulaire
  static bool hasErrors(Map<String, String?> errors) {
    return errors.values.any((error) => error != null);
  }
}
