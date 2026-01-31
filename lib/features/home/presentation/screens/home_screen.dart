import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/calendar_strip.dart';
// Importação da tela de criação de nota
import '../../../journal/presentation/screens/new_journal_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView( // Permite rolagem em telas menores
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Cabeçalho
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hi, User', // Futuramente virá do banco de dados
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        'How are you feeling today?',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.grey[200],
                    radius: 24,
                    child: Icon(PhosphorIcons.user(), color: Colors.black),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),

              // 2. Faixa de Calendário (Widget separado)
              const CalendarStrip(),

              const SizedBox(height: 24),

              // 3. Card Amarelo (Daily Affirmations)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.mustard,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily affirmations',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Begin with mindful morning reflections.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.black54,
                          ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        const Icon(PhosphorIconsRegular.quotes, color: Colors.black54),
                        const SizedBox(width: 8),
                        const Text(
                          "- John Doe", 
                          style: TextStyle(color: Colors.black54, fontStyle: FontStyle.italic)
                        ),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // 4. Seção "Today's Entries"
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Entries",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "January 22, 2026", // Data estática por enquanto
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),

              // Card de Exemplo de Nota (Morning Reflection)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Ícone de Humor
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: AppColors.scaffoldLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Text("😌", style: TextStyle(fontSize: 24)),
                    ),
                    const SizedBox(width: 16),
                    // Textos
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Morning Reflection",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "I woke up to the soft light filtering through my window...",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.grey[600], fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    // Hora
                    Text(
                      "7:36 PM",
                      style: TextStyle(color: Colors.grey[400], fontSize: 12),
                    ),
                  ],
                ),
              ),
              
              // Espaço extra no final para o FAB não cobrir conteúdo
              const SizedBox(height: 80), 
            ],
          ),
        ),
      ),
      
      // Botão Flutuante Conectado à Tela de Nova Nota
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NewJournalScreen(),
              fullscreenDialog: true, // Abre estilo modal (de baixo para cima)
            ),
          );
        },
        backgroundColor: AppColors.mustard,
        shape: const CircleBorder(),
        child: const Icon(PhosphorIconsBold.plus, color: Colors.black),
      ),
    );
  }
}