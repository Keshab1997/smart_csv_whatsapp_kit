class WhatsAppTemplateBuilder {
  static String normalizePhone(
    String rawPhone, {
    String defaultCountryCode = '91',
  }) {
    final digits = rawPhone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '';
    if (digits.length == 10) {
      return '$defaultCountryCode$digits';
    }
    if (digits.length == 11 && digits.startsWith('0')) {
      return '$defaultCountryCode${digits.substring(1)}';
    }
    return digits;
  }

  static String buildWhatsAppUrl({
    String? phone,
    required String message,
    String defaultCountryCode = '91',
  }) {
    final normalized = phone == null
        ? ''
        : normalizePhone(phone, defaultCountryCode: defaultCountryCode);
    final encodedText = Uri.encodeComponent(message);
    if (normalized.isEmpty) {
      return 'https://wa.me/?text=$encodedText';
    }
    return 'https://wa.me/$normalized?text=$encodedText';
  }

  static String paymentDueReminder({
    required String customerName,
    required String shopName,
    required double dueAmount,
    String currencySymbol = '₹',
    String? upiId,
    bool bangla = false,
  }) {
    final amt = '$currencySymbol${dueAmount.toStringAsFixed(2)}';
    if (bangla) {
      return [
        'নমস্কার $customerName,',
        '*$shopName*-এ আপনার বকেয়া হিসাব: *$amt*।',
        if (upiId != null && upiId.trim().isNotEmpty)
          'UPI আইডি: ${upiId.trim()}',
        'সুবিধামতো পেমেন্ট করে জানালে ধন্যবাদ।',
      ].join('\n');
    }
    return [
      'Hello $customerName,',
      'Gentle reminder from *$shopName*: your pending balance is *$amt*.',
      if (upiId != null && upiId.trim().isNotEmpty) 'UPI ID: ${upiId.trim()}',
      'Thank you!',
    ].join('\n');
  }

  static String dailyKhataSummary({
    required String dateLabel,
    required double totalIn,
    required double totalOut,
    String currencySymbol = '₹',
    bool bangla = false,
  }) {
    final net = totalIn - totalOut;
    final inStr = '$currencySymbol${totalIn.toStringAsFixed(2)}';
    final outStr = '$currencySymbol${totalOut.toStringAsFixed(2)}';
    final netStr = '$currencySymbol${net.toStringAsFixed(2)}';
    if (bangla) {
      return '📊 *দৈনিক হিসাব ($dateLabel)*\n'
          '• জমা: $inStr\n'
          '• খরচ: $outStr\n'
          '• উদ্বৃত্ত: *$netStr*';
    }
    return '📊 *Daily Summary ($dateLabel)*\n'
        '• Total In: $inStr\n'
        '• Total Out: $outStr\n'
        '• Net Balance: *$netStr*';
  }
}
