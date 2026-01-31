import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock de notas
    final notes = [
      {'title': 'Shopping List', 'content': 'Milk, Eggs, Bread...', 'color': 0xFFFFEDA6}, // Amarelo
      {'title': 'Project Ideas', 'content': 'App with AI concierge...', 'color': 0xFFE0F7FA}, // Azul
      {'title': 'Meeting Notes', 'content': 'Discuss budget for Q4...', 'color': 0xFFF3E5F5}, // Roxo
      {'title': 'Books to Read', 'content': 'Clean Code, Pragmatic...', 'color': 0xFFFFFFFF}, // Branco
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("My Notes", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          IconButton(icon: const Icon(PhosphorIconsRegular.magnifyingGlass, color: Colors.black), onPressed: () {}),
          IconButton(icon: const Icon(PhosphorIconsRegular.sliders, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85, // Notas mais altas que largas
          ),
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];
            return _buildNoteCard(
              title: note['title'] as String,
              content: note['content'] as String,
              color: Color(note['color'] as int),
            );
          },
        ),
      ),
    );
  }

  Widget _buildNoteCard({required String title, required String content, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4))
        ],
        border: color == Colors.white ? Border.all(color: Colors.grey[200]!) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              content,
              style: TextStyle(color: Colors.grey[700], fontSize: 13, height: 1.4),
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text("Jan 28", style: TextStyle(fontSize: 10, color: Colors.grey[500])),
               Icon(PhosphorIconsFill.star, size: 16, color: Colors.grey[300]),
            ],
          )
        ],
      ),
    );
  }
}