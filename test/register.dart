import 'package:flutter/services.dart';

class ThousandsSeparatorInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    int selectionIndex = newValue.selection.end;

    final text = newValue.text.replaceAll(RegExp(r'[^\d]'), ''); // Remove non-numeric characters
    final number = int.parse(text); // Parse the text to an integer
    final formattedText = number.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    ); // Format the number with thousands separators

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: selectionIndex), // Keep the selection at the end
    );
  }
}