import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/gemini_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  final GeminiService _geminiService = GeminiService();
  
  bool _isLoading = false;
  String? _result;

  Future<void> _search() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;

    setState(() {
      _isLoading = true;
      _result = null;
    });

    final bio = await _geminiService.getBiography(name);

    setState(() {
      _isLoading = false;
      _result = bio;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0), // A warm, historical background color
      appBar: AppBar(
        title: Text(
          'حكيم الزمان',
          style: GoogleFonts.amiri(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF8B5E34), // A brownish color
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'استكشف سير الشخصيات التاريخية العربية بطريقة ذكية',
                textAlign: TextAlign.center,
                style: GoogleFonts.cairo(
                  fontSize: 16,
                  color: Colors.brown[800],
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _controller,
                style: GoogleFonts.cairo(),
                decoration: InputDecoration(
                  hintText: 'أدخل اسم الشخصية (مثال: ابن رشد)',
                  hintStyle: GoogleFonts.cairo(color: Colors.grey[600]),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.brown.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.brown.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF8B5E34), width: 2),
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search, color: Color(0xFF8B5E34)),
                    onPressed: _search,
                  ),
                ),
                onSubmitted: (_) => _search(),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.brown.shade100),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(13), // ~0.05 opacity
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: _isLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF8B5E34),
                          ),
                        )
                      : _result != null
                          ? Markdown(
                              data: _result!,
                              styleSheet: MarkdownStyleSheet(
                                p: GoogleFonts.cairo(fontSize: 16, height: 1.5, color: Colors.black87),
                                h1: GoogleFonts.amiri(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF8B5E34)),
                                h2: GoogleFonts.amiri(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF8B5E34)),
                                h3: GoogleFonts.amiri(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF8B5E34)),
                                listBullet: GoogleFonts.cairo(fontSize: 16, color: Colors.black87),
                              ),
                            )
                          : Center(
                              child: Text(
                                'النتائج ستظهر هنا',
                                style: GoogleFonts.cairo(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
