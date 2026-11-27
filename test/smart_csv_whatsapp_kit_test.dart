import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_csv_whatsapp_kit/smart_csv_whatsapp_kit.dart';

void main() {
  test('SmartCsvCodec round-trips Bangla cells, quotes, commas, and BOM', () {
    final csv = SmartCsvCodec.encode([
      ['তারিখ', 'বিবরণ', 'টাকা'],
      ['2026-11-28', 'চাল, ডাল ও "তেল"', 450.50],
    ]);
    expect(csv.startsWith(SmartCsvCodec.utf8Bom), isTrue);

    final parsed = SmartCsvCodec.decode(csv);
    expect(parsed, hasLength(2));
    expect(parsed[0][0], 'তারিখ');
    expect(parsed[1][1], 'চাল, ডাল ও "তেল"');
    expect(parsed[1][2], '450.5');
  });

  test('WhatsAppTemplateBuilder normalizes Indian phone and Bangla reminder',
      () {
    final msg = WhatsAppTemplateBuilder.paymentDueReminder(
      customerName: 'রাহুল',
      shopName: 'সরকার স্টোর',
      dueAmount: 320,
      upiId: 'sarkar@oksbi',
      bangla: true,
    );
    expect(msg, contains('সরকার স্টোর'));
    expect(msg, contains('₹320.00'));

    final url = WhatsAppTemplateBuilder.buildWhatsAppUrl(
      phone: '098300 12345',
      message: msg,
    );
    expect(url, startsWith('https://wa.me/919830012345?text='));
  });

  testWidgets('WhatsAppReminderCard renders Bangla preview and fires callback',
      (tester) async {
    String? launchedUrl;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WhatsAppReminderCard(
            phone: '9830012345',
            message: 'নমস্কার, বকেয়া ₹100',
            strings: const CsvWhatsAppStrings.bn(),
            onOpenWhatsAppUrl: (url) => launchedUrl = url,
          ),
        ),
      ),
    );

    await tester.tap(find.text('WhatsApp-এ পাঠান'));
    expect(launchedUrl, contains('wa.me/919830012345'));
  });
}
