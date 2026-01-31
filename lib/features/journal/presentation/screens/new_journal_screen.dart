import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';

class NewJournalScreen extends StatefulWidget {
  const NewJournalScreen({super.key});

  @override
  State<NewJournalScreen> createState() => _NewJournalScreenState();
}

class _NewJournalScreenState extends State<NewJournalScreen> {
  // Mockup de estado para o Mood
  String selectedMood = "Happy";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "New Journal",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close", style: TextStyle(color: Colors.black)),
          )
        ],
        leading: const SizedBox(), // Esconde o botão voltar padrão
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título
            _buildLabel("Title"),
            _buildInput(hint: "Morning Reflection"),

            const SizedBox(height: 20),

            // Mood Selector (Simulando o Dropdown da imagem)
            _buildLabel("Mood"),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedMood,
                  isExpanded: true,
                  icon: const Icon(PhosphorIconsBold.caretDown),
                  items: ["Happy", "Sad", "Calm", "Anxious"].map((String mood) {
                    return DropdownMenuItem<String>(
                      value: mood,
                      child: Row(
                        children: [
                          Text(_getMoodEmoji(mood), style: const TextStyle(fontSize: 20)),
                          const SizedBox(width: 10),
                          Text(mood, style: const TextStyle(color: Colors.blue)), // Cor azul como na imagem
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => selectedMood = val!),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tags
            _buildLabel("Tags (comma separated)"),
            _buildInput(hint: "Personal, Calm"),

            const SizedBox(height: 20),

            // Highlights
            _buildLabel("Highlights (one per line)"),
            Container(
              height: 100,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const TextField(
                maxLines: null,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "One thing I'm grateful for\nOne small win",
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Write Area
            _buildLabel("Write"),
            Container(
              height: 200, // Área maior
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const TextField(
                maxLines: null,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Start writing here...",
                ),
              ),
            ),
            
            const SizedBox(height: 32),

            // Botão Salvar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Lógica de salvar no Isar/Backend virá depois
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mustard,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  elevation: 0,
                ),
                child: const Text("Save Entry", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  Widget _buildInput({required String hint}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          hintStyle: TextStyle(color: Colors.grey[400]),
        ),
      ),
    );
  }

  String _getMoodEmoji(String mood) {
    switch (mood) {
      case "Happy": return "😋";
      case "Sad": return "😢";
      case "Calm": return "😌";
      case "Anxious": return "😰";
      default: return "😐";
    }
  }
}