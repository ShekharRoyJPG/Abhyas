import 'dart:convert';

class FirebaseWebConfig {
  const FirebaseWebConfig({
    required this.apiKey,
    required this.projectId,
    this.appId = '',
    this.authDomain = '',
    this.storageBucket = '',
    this.messagingSenderId = '',
  });

  final String apiKey;
  final String projectId;
  final String appId;
  final String authDomain;
  final String storageBucket;
  final String messagingSenderId;

  Map<String, dynamic> toJson() => {
        'apiKey': apiKey,
        'projectId': projectId,
        'appId': appId,
        'authDomain': authDomain,
        'storageBucket': storageBucket,
        'messagingSenderId': messagingSenderId,
      };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());

  factory FirebaseWebConfig.fromJson(Map<String, dynamic> json) =>
      FirebaseWebConfig(
        apiKey: (json['apiKey'] ?? '').toString().trim(),
        projectId: (json['projectId'] ?? '').toString().trim(),
        appId: (json['appId'] ?? '').toString().trim(),
        authDomain: (json['authDomain'] ?? '').toString().trim(),
        storageBucket: (json['storageBucket'] ?? '').toString().trim(),
        messagingSenderId: (json['messagingSenderId'] ?? '').toString().trim(),
      );
}

/// Forgiving parser accepting Firebase Console JS snippets, JSON, or key-value
/// text with trailing commas and single/curly quotes (Section 10.1).
abstract final class FirebaseConfigParser {
  static FirebaseWebConfig parse(String raw) {
    var text = raw.trim();
    if (text.isEmpty) {
      throw const FormatException('Please paste a Firebase config.');
    }

    // Normalize curly quotes to straight quotes
    text = text
        .replaceAll('\u2018', "'")
        .replaceAll('\u2019', "'")
        .replaceAll('\u201C', '"')
        .replaceAll('\u201D', '"');

    // Strip JS variable declaration prefix & trailing semicolon
    text = text.replaceFirst(
      RegExp(r'^(?:export\s+)?(?:const|let|var)\s+\w+\s*=\s*'),
      '',
    );
    text = text.replaceFirst(RegExp(r';\s*$'), '').trim();

    // Extract fields via regex if JS object literal or key:value pairs
    String? extractField(String key) {
      final pattern = RegExp(
        '''["']?$key["']?\\s*:\\s*["']([^"']*)["']''',
        multiLine: true,
      );
      return pattern.firstMatch(text)?.group(1)?.trim();
    }

    // Try strict JSON first after stripping trailing commas
    final noTrailingCommas = text.replaceAll(RegExp(r',\s*([}\]])'), r'$1');
    Map<String, dynamic>? parsedMap;
    try {
      final decoded = jsonDecode(noTrailingCommas);
      if (decoded is Map) {
        parsedMap = Map<String, dynamic>.from(decoded);
      }
    } catch (_) {
      // Fallback to regex field extraction for unquoted JS keys / single quotes
    }

    final apiKey =
        (parsedMap?['apiKey'] ?? extractField('apiKey') ?? '').toString().trim();
    final projectId = (parsedMap?['projectId'] ?? extractField('projectId') ?? '')
        .toString()
        .trim();

    if (apiKey.isEmpty) {
      throw const FormatException('Missing required field: apiKey');
    }
    if (projectId.isEmpty) {
      throw const FormatException('Missing required field: projectId');
    }

    return FirebaseWebConfig(
      apiKey: apiKey,
      projectId: projectId,
      appId: (parsedMap?['appId'] ?? extractField('appId') ?? '').toString().trim(),
      authDomain:
          (parsedMap?['authDomain'] ?? extractField('authDomain') ?? '')
              .toString()
              .trim(),
      storageBucket:
          (parsedMap?['storageBucket'] ?? extractField('storageBucket') ?? '')
              .toString()
              .trim(),
      messagingSenderId: (parsedMap?['messagingSenderId'] ??
              extractField('messagingSenderId') ??
              '')
          .toString()
          .trim(),
    );
  }
}
