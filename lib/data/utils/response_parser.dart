import 'json_safe_parser.dart';

class ResponseParser {
  static Map<String, dynamic> successPayload(dynamic rawData) {
    if (rawData is List) {
      return <String, dynamic>{'data': rawData};
    }

    final root = JsonSafeParser.asMap(rawData);
    if (root.isEmpty) {
      return <String, dynamic>{};
    }

    if (root.containsKey('success') && root.containsKey('data')) {
      final data = root['data'];
      if (data is List) {
        return <String, dynamic>{'data': data};
      }

      if (data is Map || data is Map<String, dynamic>) {
        return JsonSafeParser.asMap(data);
      }

      // Some endpoints accidentally swap message/data values.
      final messageMap = JsonSafeParser.asMap(root['message']);
      if (messageMap.isNotEmpty) {
        return messageMap;
      }

      return <String, dynamic>{'data': data};
    }

    return root;
  }

  static String backendMessage(dynamic rawData, {String fallback = ''}) {
    final map = JsonSafeParser.asMap(rawData);
    if (map.isEmpty) {
      return fallback;
    }

    final errors = JsonSafeParser.asMap(map['errors']);
    if (errors.isNotEmpty) {
      final firstEntry = errors.entries.first;
      final firstList = JsonSafeParser.asList(firstEntry.value);
      if (firstList.isNotEmpty) {
        return JsonSafeParser.asString(firstList.first, fallback: fallback);
      }
      return JsonSafeParser.asString(firstEntry.value, fallback: fallback);
    }

    // Some APIs return a generic message like "Datos inválidos." plus useful
    // field errors. Prefer returning detailed errors when present.
    final message = JsonSafeParser.asString(map['message']);
    if (message.isNotEmpty) {
      return message;
    }

    return fallback;
  }
}
