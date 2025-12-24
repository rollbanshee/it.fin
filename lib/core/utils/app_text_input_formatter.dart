import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AppTextInputFormatter {
  static final phoneMaskFormatter = MaskTextInputFormatter(
    mask: '+7 ### ### ####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  static final dateMaskFormatter = MaskTextInputFormatter(
    mask: '##.##.####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  static final cardNumberFormatter = MaskTextInputFormatter(
    mask: '#### #### #### ####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  static final cardDateFormatter = MaskTextInputFormatter(
    mask: '##/##',
    filter: {"#": RegExp(r'[0-9]')},
  );

  static String getUnmaskedNumber(String masked) {
    return masked.replaceAll(RegExp(r'[^0-9]'), '');
  }
}
