import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/chat_history.dart';

class ChatDetailView extends StatelessWidget {
  final ChatHistory chat;

  const ChatDetailView({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: Text(
          chat.title,
          style: GoogleFonts.amiri(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF8B5E34),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.brown.shade100),
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.withAlpha(15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: MarkdownBody(
                data: chat.content,
                selectable: true,
                styleSheet: MarkdownStyleSheet(
                  p: GoogleFonts.cairo(
                    fontSize: 16,
                    height: 1.8,
                    color: Colors.black87,
                  ),
                  h1: GoogleFonts.amiri(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF8B5E34),
                  ),
                  h2: GoogleFonts.amiri(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF8B5E34),
                  ),
                  h3: GoogleFonts.amiri(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF8B5E34),
                  ),
                  listBullet: GoogleFonts.cairo(
                    fontSize: 16,
                    color: const Color(0xFF8B5E34),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
