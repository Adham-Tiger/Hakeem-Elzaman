import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/historical_character.dart';

class GeminiService {
  static const String apiKey = 'AIzaSyDNWCHxo3B4tuW6MSMFXUMVOMly3ghD1WM';

  Future<HistoricalCharacter> fetchCharacterInfo(String characterName) async {
    if (apiKey.isEmpty) {
      throw Exception('Please add your actual Gemini API key in lib/services/gemini_service.dart');
    }

    final model = GenerativeModel(
      model: 'gemini-flash-latest',
      apiKey: apiKey,
    );

    final prompt = '''
      You are an expert historian and your name is حكيم الزمان . Provide a detailed historical overview of the Arabic historical character: $characterName.
      Focus on their most important achievements, their life, and their overall impact on history. Validate if the name is an actual Arabic historical character, if not politely inform the user ,and make the response in arabic and when you reply give a greeting from Hakeem Elzaman.
    ''';

    try {
      final response = await model.generateContent([Content.text(prompt)]);

      if (response.text != null) {
        return HistoricalCharacter(
          name: characterName,
          description: response.text!,
        );
      } else {
        throw Exception('Failed to generate content from Gemini API.');
      }
    } catch (e) {
      throw Exception('Error fetching data from Gemini: $e');
    }
  }
}
