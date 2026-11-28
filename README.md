# smart_csv_whatsapp_kit

Excel-safe, Bangla-safe CSV import/export + ready-made WhatsApp business message templates (`wa.me` deep links) for Flutter khata/shop apps (EN + বাংলা):

- **`SmartCsvCodec`** — RFC-style CSV encode/decode with **UTF-8 BOM** so Excel opens বাংলা text correctly (no mojibake), proper quoting/escaping of commas, quotes and newlines, CRLF rows
- **Zero dependencies** — pure Dart, also usable in CLIs/servers
- **`WhatsAppTemplateBuilder`** — `wa.me` URL builder with Indian phone normalization (10-digit → `91…`, strips `0`/`+`/spaces) and polished bilingual templates:
  - `paymentDueReminder` — due-amount reminder with optional UPI ID (EN or বাংলা)
  - `dailyKhataSummary` — 📊 daily in/out/net summary message
- **Widgets included** — `CsvExportActionTile` (settings-page export row) and `WhatsAppReminderCard` (preview + send); EN / বাংলা via `CsvWhatsAppStrings.bn()`

## Install

```yaml
dependencies:
  smart_csv_whatsapp_kit:
    git:
      url: https://github.com/Keshab1997/smart_csv_whatsapp_kit.git
      ref: main
```

## Quick Start

```dart
import 'package:smart_csv_whatsapp_kit/smart_csv_whatsapp_kit.dart';

// 1) Export ledger rows to Excel-safe CSV (Bangla survives):
final bytes = SmartCsvCodec.encodeBytes([
  ['তারিখ', 'নাম', 'টাকা'],
  ['2026-11-28', 'রহিম স্টোর', 1250],
]);
await File(path).writeAsBytes(bytes);   // or share via share_plus

// 2) Import back:
final rows = SmartCsvCodec.decode(await File(path).readAsString());

// 3) WhatsApp payment reminder in বাংলা:
final message = WhatsAppTemplateBuilder.paymentDueReminder(
  customerName: 'রহিম',
  shopName: 'কেশব স্টোর',
  dueAmount: 1250,
  upiId: 'keshab@upi',
  bangla: true,
);
final url = WhatsAppTemplateBuilder.buildWhatsAppUrl(
  phone: '01712-345678',        // normalized automatically
  message: message,
);
launchUrl(Uri.parse(url));      // opens WhatsApp chat pre-filled

// 4) Daily summary blast:
WhatsAppTemplateBuilder.dailyKhataSummary(
  dateLabel: '28/11/2026', totalIn: 5400, totalOut: 2100, bangla: true);
```

## API

| Symbol | What it does |
|---|---|
| `SmartCsvCodec.encode(rows, {includeUtf8Bom})` / `encodeBytes` | CSV string / `Uint8List` with BOM for Excel |
| `SmartCsvCodec.decode(csvText)` | tolerant parser → `List<List<String>>` (handles BOM, quotes, CRLF) |
| `WhatsAppTemplateBuilder.normalizePhone(raw, {defaultCountryCode})` | digits-only, country-code-prefixed phone |
| `WhatsAppTemplateBuilder.buildWhatsAppUrl({phone, message})` | `https://wa.me/<phone>?text=…` (phone optional) |
| `paymentDueReminder` / `dailyKhataSummary` | bilingual business message templates |
| `CsvExportActionTile` / `WhatsAppReminderCard` | drop-in Material 3 UI |
| `CsvWhatsAppStrings` / `.bn()` | all labels, English / বাংলা |
