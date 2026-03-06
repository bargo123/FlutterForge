import 'dart:convert';

import 'package:http/http.dart' as http;

/// Calls Ollama locally for AI Project Architect. Returns structured JSON
/// operations only. No cloud APIs, no paid services.
class AIService {
  AIService({
    this.baseUrl = 'http://localhost:11434',
    this.preferredModel = 'deepseek-coder',
    this.fallbackModel = 'llama3',
    this.temperature = 0.1,
  });

  final String baseUrl;
  final String preferredModel;
  final String fallbackModel;
  final double temperature;

  static const String _systemPrompt = r'''You are an AI Project Architect for Flutter apps. You output JSON only.

RULES:
- Output ONLY a single JSON object. No greeting, no explanation, no text before or after.
- Always include the "operations" array. Use an empty array [] only if the request is not about code (e.g. "hi").
- For ANY request about creating/changing/removing UI or code, you MUST add one or more operations.

Allowed types: create_file, update_file, delete_file, update_pubspec
Allowed paths: lib/, lib/screens/, lib/widgets/, lib/features/, lib/core/, lib/routes.dart, pubspec.yaml
Never touch: ios/, android/, macos/, windows/, linux/, .git/, build/

Schema: {"operations": [{"type": "<type>", "path": "<path>", "content": "<full file content as string>"}]}

Example - User: "Create a login screen"
Output: {"operations": [{"type": "create_file", "path": "lib/screens/login_screen.dart", "content": "import \"package:flutter/material.dart\";\n\nclass LoginScreen extends StatelessWidget {\n  const LoginScreen({super.key});\n  @override\n  Widget build(BuildContext context) {\n    return Scaffold(body: Center(child: Text(\"Login\")));\n  }\n}"}]}

Example - User: "remove the debug banner"
Output: {"operations": [{"type": "update_file", "path": "lib/main.dart", "content": "<existing main.dart content with MaterialApp( debugShowCheckedModeBanner: false, ...>"}]}

For "create screen" with no name: create lib/screens/screen.dart or lib/screens/new_screen.dart with a simple Scaffold.
If the request is unclear or not about code: {"operations": []}''';

  /// Sends the user request to Ollama and returns the parsed JSON object.
  /// Throws [AIServiceException] if the response is not valid JSON or Ollama fails.
  Future<Map<String, dynamic>> request(String userRequest) async {
    final prompt =
        'Reply with ONLY a JSON object. No greeting, no explanation, no text before or after. '
        'Start your response with { and end with }.\n\nUser Request:\n$userRequest';
    final uri = Uri.parse('$baseUrl/api/generate');

    Map<String, dynamic> body = {
      'model': preferredModel,
      'system': _systemPrompt,
      'prompt': prompt,
      'stream': false,
      'options': {'temperature': temperature},
    };

    http.Response response;
    try {
      response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
    } catch (e) {
      final msg = e.toString();
      if (msg.contains('Connection refused') || msg.contains('SocketException')) {
        throw AIServiceException(
          'Ollama is not running. Start Ollama (run "ollama serve" in a terminal or open the Ollama app), then try again.',
        );
      }
      throw AIServiceException('Ollama request failed: $e');
    }

    if (response.statusCode != 200) {
      if (response.statusCode == 404 && preferredModel != fallbackModel) {
        return _requestWithModel(fallbackModel, prompt, uri);
      }
      throw _exceptionForStatus(response.statusCode, response.body);
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>?;
    if (decoded == null) {
      throw AIServiceException('Ollama response is not JSON');
    }

    final rawResponse = decoded['response'] as String?;
    if (rawResponse == null || rawResponse.isEmpty) {
      throw AIServiceException('Ollama response has no "response" field');
    }

    final stripped = _stripMarkdown(rawResponse);
    return _parseResponseJson(stripped);
  }

  Future<Map<String, dynamic>> _requestWithModel(
    String model,
    String prompt,
    Uri uri,
  ) async {
    final body = {
      'model': model,
      'system': _systemPrompt,
      'prompt': prompt,
      'stream': false,
      'options': {'temperature': temperature},
    };
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    if (response.statusCode != 200) {
      throw _exceptionForStatus(response.statusCode, response.body);
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>?;
    if (decoded == null) throw AIServiceException('Ollama response is not JSON');
    final rawResponse = decoded['response'] as String?;
    if (rawResponse == null || rawResponse.isEmpty) {
      throw AIServiceException('Ollama response has no "response" field');
    }
    final stripped = _stripMarkdown(rawResponse);
    return _parseResponseJson(stripped);
  }

  /// Removes markdown code fences so we get raw JSON.
  String _stripMarkdown(String raw) {
    String s = raw.trim();
    const jsonStart = '```json';
    const jsonEnd = '```';
    if (s.startsWith(jsonStart)) {
      s = s.substring(jsonStart.length).trim();
    } else if (s.startsWith('```')) {
      s = s.substring(3).trim();
    }
    if (s.endsWith(jsonEnd)) {
      s = s.substring(0, s.length - jsonEnd.length).trim();
    } else if (s.endsWith('```')) {
      s = s.substring(0, s.length - 3).trim();
    }
    return s;
  }

  /// Parses the response string as JSON. Tries direct parse, then extracts
  /// a JSON object from the text (e.g. if model added a greeting).
  Map<String, dynamic> _parseResponseJson(String stripped) {
    try {
      final decoded = jsonDecode(stripped);
      if (decoded is! Map<String, dynamic>) {
        throw AIServiceException('Response JSON is not an object');
      }
      return decoded;
    } on FormatException catch (_) {
      final extracted = _extractJsonObject(stripped);
      if (extracted != null) return extracted;
      throw AIServiceException(
        'Response is not valid JSON. Try sending your request again.',
      );
    }
  }

  /// Tries to find a JSON object in the string (first { to matching }).
  Map<String, dynamic>? _extractJsonObject(String s) {
    final start = s.indexOf('{');
    if (start < 0) return null;
    var depth = 0;
    var inString = false;
    var escape = false;
    for (var i = start; i < s.length; i++) {
      final c = s.codeUnitAt(i);
      if (escape) {
        escape = false;
        continue;
      }
      if (inString) {
        if (c == 0x22) inString = false;
        if (c == 0x5C) escape = true;
        continue;
      }
      if (c == 0x22) {
        inString = true;
        continue;
      }
      if (c == 0x7B) {
        depth++;
        continue;
      }
      if (c == 0x7D) {
        depth--;
        if (depth == 0) {
          try {
            final decoded = jsonDecode(s.substring(start, i + 1));
            if (decoded is Map<String, dynamic>) return decoded;
          } catch (_) {}
          return null;
        }
      }
    }
    return null;
  }

  AIServiceException _exceptionForStatus(int statusCode, String body) {
    if (statusCode == 404 &&
        (body.contains('model') && body.contains('not found'))) {
      return AIServiceException(
        'No AI model installed. In a terminal run: ollama pull deepseek-coder '
        '(or ollama pull llama3). Then try again.',
      );
    }
    return AIServiceException('Ollama returned $statusCode: $body');
  }
}

class AIServiceException implements Exception {
  AIServiceException(this.message);
  final String message;
  @override
  String toString() => 'AIServiceException: $message';
}
