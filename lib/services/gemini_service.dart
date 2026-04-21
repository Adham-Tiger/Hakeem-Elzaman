import 'package:google_generative_ai/google_generative_ai.dart';
import '../constants.dart';

class GeminiService {
  late final GenerativeModel _model;

  GeminiService() {
    // We use the gemini-1.5-flash model which is the fast and default robust model
    _model = GenerativeModel(
      model: 'gemini-flash-latest',
      apiKey: Constants.geminiApiKey,
    );
  }

  Future<String?> getBiography(String characterName) async {
    try {
      final prompt = '''
أنت مؤرخ عربي وخبير في الشخصيات التاريخية. 
اكتب سيرة ذاتية مفصلة ولكن موجزة عن "$characterName".
يجب أن تتضمن السيرة:
- نبذة عن حياته/نشأته.
- أهم إنجازاته.
- وفاته وإرثه.
اكتب النص بتنسيق Markdown ليكون مقروءًا ومميزًا. إذا كان الاسم غير معروف لك أو ليس طابعًا لشخصية تاريخية، فاعتذر بلباقة موضحاً أنك غير متأكد من هذه الشخصية.
''';
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      return response.text;
    } catch (e) {
      return 'عذراً، حدث خطأ أثناء الاتصال بالذكاء الاصطناعي.\nالخطأ: $e\n';
    }
  }
}
