import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';

class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(PhosphorIconsFill.sparkle, color: AppColors.mustardDark, size: 20),
            const SizedBox(width: 8),
            const Text("Concierge", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
      body: Column(
        children: [
          // Área de Chat
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildBotMessage("Hello! I'm your local assistant. I can help you create notes, lists, or organize your day. What's on your mind?"),
                _buildUserMessage("Create a shopping list for a vegan lasagna."),
                _buildBotMessage("Sure! I've created a note 'Vegan Lasagna' with:\n- Zucchini\n- Tomato Sauce\n- Tofu\n- Spinach"),
                // Card de Nota Gerada dentro do Chat
                Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 8, left: 40),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[200]!)
                  ),
                  child: const Row(
                    children: [
                      Icon(PhosphorIconsRegular.note, color: Colors.grey),
                      SizedBox(width: 8),
                      Text("Note Created: Vegan Lasagna", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))
                    ],
                  ),
                )
              ],
            ),
          ),

          // Área de Input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.scaffoldLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(PhosphorIconsRegular.plus, color: Colors.grey),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.scaffoldLight,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Ask me anything...",
                        hintStyle: TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                CircleAvatar(
                  backgroundColor: AppColors.mustard,
                  child: const Icon(PhosphorIconsRegular.paperPlaneRight, color: Colors.black),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildUserMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16, left: 60),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: const BoxDecoration(
          color: Colors.black, // Estilo do usuário (Preto)
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(4),
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildBotMessage(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16, right: 60),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(24),
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))
          ]
        ),
        child: Text(text, style: const TextStyle(color: Colors.black87)),
      ),
    );
  }
}