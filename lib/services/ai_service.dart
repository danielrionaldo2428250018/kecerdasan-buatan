import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/analysis_models.dart';

String requireKey(String key, String name) {
  final t = key.trim();
  if (t.isEmpty) {
    throw Exception('API key $name belum diatur. Buka Profil → Integrasi AI.');
  }
  return t;
}

Future<String> summarizeOpenAI(String text, String apiKey, String model) async {
  final key = requireKey(apiKey, 'OpenAI');
  final m = model.isEmpty ? 'gpt-4o-mini' : model;
  final res = await http.post(
    Uri.parse('https://api.openai.com/v1/chat/completions'),
    headers: {
      'Authorization': 'Bearer $key',
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'model': m,
      'messages': [
        {
          'role': 'system',
          'content':
              'You are a precise summarizer. Reply with only the summary paragraph in the same language as the input. No preamble.',
        },
        {
          'role': 'user',
          'content': 'Summarize the following text concisely:\n\n$text',
        },
      ],
      'temperature': 0.3,
      'max_tokens': 1024,
    }),
  );
  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw Exception('OpenAI: ${res.statusCode} ${res.body}');
  }
  final data = jsonDecode(res.body) as Map<String, dynamic>;
  final choices = data['choices'] as List<dynamic>?;
  final content =
      (choices?.first as Map<String, dynamic>?)?['message'] as Map<String, dynamic>?;
  final out = content?['content'] as String?;
  if (out == null || out.trim().isEmpty) throw Exception('OpenAI: respons kosong');
  return out.trim();
}

Future<String> summarizeAnthropic(String text, String apiKey, String model) async {
  final key = requireKey(apiKey, 'Anthropic');
  final m = model.isEmpty ? 'claude-3-5-haiku-20241022' : model;
  final res = await http.post(
    Uri.parse('https://api.anthropic.com/v1/messages'),
    headers: {
      'x-api-key': key,
      'anthropic-version': '2023-06-01',
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'model': m,
      'max_tokens': 1024,
      'messages': [
        {
          'role': 'user',
          'content':
              'Summarize the following text concisely in the same language. Reply with summary only:\n\n$text',
        },
      ],
    }),
  );
  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw Exception('Anthropic: ${res.statusCode} ${res.body}');
  }
  final data = jsonDecode(res.body) as Map<String, dynamic>;
  final content = data['content'] as List<dynamic>?;
  String? out;
  for (final b in content ?? []) {
    final map = b as Map<String, dynamic>;
    if (map['type'] == 'text') {
      out = map['text'] as String?;
      break;
    }
  }
  if (out == null || out.trim().isEmpty) throw Exception('Anthropic: respons kosong');
  return out.trim();
}

Future<String> summarizeGemini(String text, String apiKey, String model) async {
  final key = requireKey(apiKey, 'Gemini');
  final m = model.isEmpty ? 'gemini-2.0-flash' : model;
  final uri = Uri.parse(
    'https://generativelanguage.googleapis.com/v1beta/models/$m:generateContent'
    '?key=${Uri.encodeQueryComponent(key)}',
  );
  final res = await http.post(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'contents': [
        {
          'parts': [
            {
              'text': 'Summarize concisely in the same language. Summary only:\n\n$text',
            },
          ],
        },
      ],
      'generationConfig': {'temperature': 0.3, 'maxOutputTokens': 1024},
    }),
  );
  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw Exception('Gemini: ${res.statusCode} ${res.body}');
  }
  final data = jsonDecode(res.body) as Map<String, dynamic>;
  final candidates = data['candidates'] as List<dynamic>?;
  final parts =
      ((candidates?.first as Map<String, dynamic>?)?['content'] as Map<String, dynamic>?)?['parts']
          as List<dynamic>?;
  final texts = parts
      ?.map((p) => (p as Map<String, dynamic>)['text'] as String?)
      .whereType<String>()
      .join('');
  if (texts == null || texts.trim().isEmpty) throw Exception('Gemini: respons kosong');
  return texts.trim();
}

Future<String> summarizeWithAi({
  required String text,
  required AiProvider provider,
  required String apiKey,
  required String model,
}) async {
  switch (provider) {
    case AiProvider.openai:
      return summarizeOpenAI(text, apiKey, model);
    case AiProvider.anthropic:
      return summarizeAnthropic(text, apiKey, model);
    case AiProvider.gemini:
      return summarizeGemini(text, apiKey, model);
  }
}

String defaultModelFor(AiProvider p) {
  switch (p) {
    case AiProvider.openai:
      return 'gpt-4o-mini';
    case AiProvider.anthropic:
      return 'claude-3-5-haiku-20241022';
    case AiProvider.gemini:
      return 'gemini-2.0-flash';
  }
}
