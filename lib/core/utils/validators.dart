class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Телефон номерин киргизиңиз';
    }

    final cleanPhone = value.replaceAll(RegExp(r'[^\d]'), '');

    if (!cleanPhone.startsWith('996')) {
      return 'Номер 996 менен башталышы керек';
    }

    if (cleanPhone.length != 12) {
      return 'Телефон номери 12 санынан турушу керек';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Паролду киргизиңиз';
    }

    if (value.length < 7) {
      return 'Пароль кеминде 8 символдон турушу керек';
    }

    // if (!value.contains(RegExp(r'[0-9]'))) {
    //   return 'Паролдо кеминде бир цифра болушу керек';
    // }

    // if (!value.contains(RegExp(r'[A-Z]'))) {
    //   return 'Паролдо кеминде бир баш тамга болушу керек';
    // }

    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Атыңызды киргизиңиз';
    }

    if (value.length < 2) {
      return 'Аты кеминде 2 тамгадан турушу керек';
    }

    return null;
  }
}
