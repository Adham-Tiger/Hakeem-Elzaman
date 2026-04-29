import 'package:google_generative_ai/google_generative_ai.dart';

import '../constants.dart';
import '../models/biography.dart';

class GeminiService {
  GenerativeModel? _model;

  GenerativeModel _getModel() {
    final apiKey = Constants.geminiApiKey;
    if (apiKey.isEmpty) {
      throw Exception(
        'مفتاح Gemini غير موجود. أضف GEMINI_API_KEY في ملف .env ثم أعد تشغيل التطبيق بالكامل.',
      );
    }

    return _model ??= GenerativeModel(
      model: 'gemini-flash-latest',
      apiKey: apiKey,
    );
  }

  Stream<Biography> getBiographyStream(String characterName) async* {
    try {
      final prompt = '''
أنت مؤرخ عربي وخبير في الشخصيات التاريخية.
اكتب سيرة ذاتية مفصلة ولكن موجزة عن "$characterName".
يجب أن تتضمن السيرة:
- نبذة عن حياته/نشأته.
- أهم إنجازاته.
- وفاته وإرثه.
اكتب النص بتنسيق Markdown ليكون مقروءا ومميزا. إذا كان الاسم غير معروف لك أو ليس تابعا لشخصية تاريخية، فاعتذر بلباقة موضحا أنك غير متأكد من هذه الشخصية.
''';
      final content = [Content.text(prompt)];
      final responseStream = _getModel().generateContentStream(content);

      String fullText = '';
      await for (final chunk in responseStream) {
        if (chunk.text != null) {
          fullText += chunk.text!;
          yield Biography(content: fullText);
        }
      }
    } catch (e) {
      yield Biography(
        content: 'عذرا، حدث خطأ أثناء الاتصال بالذكاء الاصطناعي.\nالخطأ: $e\n',
      );
    }
  }
}
