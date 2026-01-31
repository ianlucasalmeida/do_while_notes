import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
// Importação da tela de criação (certifique-se que o arquivo está na mesma pasta ou ajuste o caminho)
import 'new_journal_screen.dart';

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header com Navegação
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(PhosphorIconsBold.caretLeft),
                    onPressed: () {
                      // Se essa tela for acessada via push, o pop funciona.
                      // Se for via BottomBar, talvez não precise de ação ou volte para Home.
                      Navigator.of(context).maybePop(); 
                    },
                  ),
                  const Text("My Journal", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(
                    icon: const Icon(PhosphorIconsBold.dotsThree),
                    onPressed: () {},
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Contador Grande
              const Center(
                child: Column(
                  children: [
                    Text("2", style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
                    Text("Celebrate what made you smile today.", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Card do Gráfico de Emoções
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Emotions", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const Text("Here are four core emotions for your journal", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 24),
                    
                    // Gráfico de Barras Simplificado
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBar(context, label: "Happy", height: 40, color: AppColors.mustard),
                        _buildBar(context, label: "Sad", height: 20, color: Colors.grey[200]!),
                        _buildBar(context, label: "Calm", height: 80, color: Colors.green),
                        _buildBar(context, label: "Anxious", height: 60, color: Colors.grey[600]!),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Botão Grande Amarelo "Create a New Journal"
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // AQUI: Abre a tela de Novo Diário
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NewJournalScreen(),
                        fullscreenDialog: true, // Abre de baixo para cima
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mustard,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    elevation: 0,
                  ),
                  child: const Text("Create a New Journal", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBar(BuildContext context, {required String label, required double height, required Color color}) {
    return Column(
      children: [
        Container(
          width: 40,
          height: height, // Altura dinâmica simulada
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
        const Text("50%", style: TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}