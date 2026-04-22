import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

import '../models/chat_history.dart';
import 'chat_detail_view.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: Text(
          'سجل البحث',
          style: GoogleFonts.amiri(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF8B5E34),
        centerTitle: true,
        elevation: 0,
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<ChatHistory>('chat_history').listenable(),
        builder: (context, Box<ChatHistory> box, _) {
          final historyList = box.values.toList().reversed.toList();

          if (historyList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64, color: Colors.brown.shade200),
                  const SizedBox(height: 16),
                  Text(
                    'لا يوجد سجل للبحث',
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                      color: Colors.brown.shade300,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: historyList.length,
            itemBuilder: (context, index) {
              final chat = historyList[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    chat.title,
                    style: GoogleFonts.amiri(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: const Color(0xFF8B5E34),
                    ),
                  ),
                  subtitle: Text(
                    DateFormat('yyyy/MM/dd - hh:mm a').format(chat.date),
                    style: GoogleFonts.cairo(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Color(0xFF8B5E34), size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatDetailView(chat: chat),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
