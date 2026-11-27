import 'dart:convert';
import 'dart:typed_data';

class SmartCsvCodec {
  static const String utf8Bom = '\uFEFF';

  static String encode(
    List<List<Object?>> rows, {
    bool includeUtf8Bom = true,
  }) {
    final buf = StringBuffer();
    if (includeUtf8Bom) {
      buf.write(utf8Bom);
    }
    for (var r = 0; r < rows.length; r++) {
      final row = rows[r];
      for (var c = 0; c < row.length; c++) {
        if (c > 0) buf.write(',');
        buf.write(_escapeCell(row[c]?.toString() ?? ''));
      }
      buf.write('\r\n');
    }
    return buf.toString();
  }

  static Uint8List encodeBytes(
    List<List<Object?>> rows, {
    bool includeUtf8Bom = true,
  }) =>
      Uint8List.fromList(
        utf8.encode(encode(rows, includeUtf8Bom: includeUtf8Bom)),
      );

  static List<List<String>> decode(String csvText) {
    var src = csvText;
    if (src.startsWith(utf8Bom)) {
      src = src.substring(1);
    }
    if (src.isEmpty) return const <List<String>>[];

    final rows = <List<String>>[];
    var currentRow = <String>[];
    final cell = StringBuffer();
    var inQuotes = false;

    for (var i = 0; i < src.length; i++) {
      final ch = src[i];
      if (inQuotes) {
        if (ch == '"') {
          if (i + 1 < src.length && src[i + 1] == '"') {
            cell.write('"');
            i += 1;
          } else {
            inQuotes = false;
          }
        } else {
          cell.write(ch);
        }
      } else {
        if (ch == '"') {
          inQuotes = true;
        } else if (ch == ',') {
          currentRow.add(cell.toString());
          cell.clear();
        } else if (ch == '\r') {
          if (i + 1 < src.length && src[i + 1] == '\n') {
            i += 1;
          }
          currentRow.add(cell.toString());
          cell.clear();
          rows.add(currentRow);
          currentRow = <String>[];
        } else if (ch == '\n') {
          currentRow.add(cell.toString());
          cell.clear();
          rows.add(currentRow);
          currentRow = <String>[];
        } else {
          cell.write(ch);
        }
      }
    }

    if (cell.isNotEmpty || currentRow.isNotEmpty) {
      currentRow.add(cell.toString());
      rows.add(currentRow);
    }
    return rows;
  }

  static String _escapeCell(String value) {
    final needsQuotes = value.contains(',') ||
        value.contains('"') ||
        value.contains('\n') ||
        value.contains('\r');
    if (!needsQuotes) return value;
    return '"${value.replaceAll('"', '""')}"';
  }
}
