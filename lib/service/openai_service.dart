import 'dart:convert';
import 'dart:typed_data';
import 'package:audioplayers/audioplayers.dart';
import 'package:http/http.dart' as http;
import 'package:norsk_tolk/utils/app_constns.dart';

class OpenAIService {
  OpenAIService();

  Future<String> translate(String from, String to, String text) async {
    final prompt =
        'Translate the following text from $from to $to. Only reply with the translation without any explanation or additional information.\n\n"$text"';

    final res = await http.post(
      Uri.parse('https://api.openai.com/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer ${AppConstns.gptToke}',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'gpt-3.5-turbo',
        'messages': [
          {
            'role': 'system',
            'content':
                'You are a professional translator. Only return the translated sentence. Do not explain or include any context.'
          },
          {'role': 'user', 'content': prompt},
        ],
        'max_tokens': 100,
        'temperature': 0.3, // for more deterministic output
      }),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['choices'][0]['message']['content'].trim();
    } else {
      throw Exception('Error ${res.statusCode}: ${res.body}');
    }
  }

  Future<Uint8List?> getSpeechFromOpenAI(String text) async {
    const String apiKey = AppConstns.gptToke; // your OpenAI key
    const String voice = 'onyx';
    const String model = 'tts-1';
    const String url = 'https://api.openai.com/v1/audio/speech';

    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': model,
        'input': text,
        'voice': voice,
        'response_format': 'mp3',
      }),
    );

    if (response.statusCode == 200) {
      Uint8List audioBytes = response.bodyBytes;

      // Save to file or play directly
      return audioBytes;
    } else {
      return null;
    }
  }
}
