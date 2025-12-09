class AppValidations {
  
  // VALIDATE BIRTHDATE
  static String? validateBirthDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Пожалуйста, введите дату рождения';
    }

    // Ожидаемый формат: дд.мм.гггг
    final RegExp dateRegExp = RegExp(r'^(\d{2})\.(\d{2})\.(\d{4})$');
    if (!dateRegExp.hasMatch(value)) {
      return 'Введите дату в формате дд.мм.гггг';
    }

    final match = dateRegExp.firstMatch(value);
    if (match == null) {
      return 'Неверный формат даты';
    }

    final day = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final year = int.parse(match.group(3)!);

    DateTime? birthDate;
    try {
      birthDate = DateTime(year, month, day);
      if (birthDate.year != year ||
          birthDate.month != month ||
          birthDate.day != day) {
        return 'Неверная дата';
      }
    } catch (e) {
      return 'Неверная дата';
    }

    final currentDate = DateTime.now();

    // Проверка на будущее
    if (birthDate.isAfter(currentDate)) {
      return 'Дата рождения не может быть в будущем';
    }

    final maxOldDate = DateTime(1900);

    // Проверка на будущее
    if (birthDate.isBefore(maxOldDate)) {
      return 'Дата рождения не может быть старше 1900 года';
    }

    // Проверка возраста (старше 18 лет)
    final age = currentDate.year - birthDate.year;
    final hasHadBirthdayThisYear =
        (currentDate.month > birthDate.month) ||
        (currentDate.month == birthDate.month &&
            currentDate.day >= birthDate.day);
    final actualAge = hasHadBirthdayThisYear ? age : age - 1;

    if (actualAge < 18) {
      return 'Вам должно быть не менее 18 лет';
    }

    return null;
  }

  static String emptyValidator(String? v) {
    if (v != null && v.trim().isEmpty) {
      return 'Поле не может быть пустым';
    }
    return '';
  }

  static String lengthValidator(String? v, length) {
    if (v != null) {
      final cleanedText = v.trim().replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
      if (cleanedText.length != length) {
        if (cleanedText.isEmpty) {
          return 'Поле не может быть пустым';
        } else {
          return 'Данное поле должно состоять из $length значений';
        }
      }
    }
    return '';
  }
}
