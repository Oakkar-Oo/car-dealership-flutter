import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import "register.dart"; 

void main() {
  group('ThousandsSeparatorInputFormatter', () {
    final formatter = ThousandsSeparatorInputFormatter();

    test('formats input with thousands separators', () {
      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '1234', selection: TextSelection.collapsed(offset: 4)),
          TextEditingValue(text: '12345', selection: TextSelection.collapsed(offset: 5)),
        ).text,
        '12,345',
      );

      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '999', selection: TextSelection.collapsed(offset: 3)),
          TextEditingValue(text: '9999', selection: TextSelection.collapsed(offset: 4)),
        ).text,
        '9,999',
      );

      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '1000000', selection: TextSelection.collapsed(offset: 7)),
          TextEditingValue(text: '10000000', selection: TextSelection.collapsed(offset: 8)),
        ).text,
        '10,000,000',
      );

      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '', selection: TextSelection.collapsed(offset: 0)),
          TextEditingValue(text: '1', selection: TextSelection.collapsed(offset: 1)),
        ).text,
        '1',
      );

      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '1,000', selection: TextSelection.collapsed(offset: 5)),
          TextEditingValue(text: '1,0002', selection: TextSelection.collapsed(offset: 6)),
        ).text,
        '10,002',
      );

      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '1,234', selection: TextSelection.collapsed(offset: 5)),
          TextEditingValue(text: '1,2345', selection: TextSelection.collapsed(offset: 6)),
        ).text,
        '12,345',
      );
    });

    test('handles empty input', () {
      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '', selection: TextSelection.collapsed(offset: 0)),
          TextEditingValue(text: '', selection: TextSelection.collapsed(offset: 0)),
        ).text,
        '',
      );
    });

    test('removes non-numeric characters', () {
      expect(
        formatter.formatEditUpdate(
          TextEditingValue(text: '1,23a4', selection: TextSelection.collapsed(offset: 6)),
          TextEditingValue(text: '1,23a45', selection: TextSelection.collapsed(offset: 7)),
        ).text,
        '12,345',
      );
    });
  });
}