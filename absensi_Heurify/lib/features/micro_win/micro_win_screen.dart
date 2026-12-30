import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/micro_win_bloc.dart';

class MicroWinScreen extends StatefulWidget {
  const MicroWinScreen({super.key});

  @override
  State<MicroWinScreen> createState() => _MicroWinScreenState();
}

class _MicroWinScreenState extends State<MicroWinScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String _selectedCategory = 'productivity';
  int _moodScore = 3;

  final List<String> _categories = [
    'productivity',
    'collaboration',
    'wellness',
    'learning',
  ];

  @override
  Widget build(final BuildContext context) {
    return BlocListener<MicroWinBloc, MicroWinState>(
      listener: (final context, final state) {
        if (state is MicroWinError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is MicroWinCreated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Micro-win berhasil dicatat!'),
              backgroundColor: AppColors.success,
              duration: Duration(seconds: 4),
            ),
          );
          _titleController.clear();
          _descController.clear();
          setState(() => _moodScore = 3);
        } else if (state is MicroWinCelebrated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Micro-win dirayakan! 🎉'),
              backgroundColor: AppColors.primary,
              duration: Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<MicroWinBloc, MicroWinState>(
        builder: (final context, final state) {
          final isLoading = state is MicroWinLoading;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(title: const Text('Micro-Win Reflection')),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.heurifyPinkSoft,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 64,
                          color: AppColors.heurifyPink,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Micro-Win Reflection',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Catat pencapaian kecil harian Anda',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          controller: _titleController,
                          decoration: const InputDecoration(
                            labelText: 'Judul Kemenangan Kecil',
                            hintText: 'Mis: Selesaikan laporan tepat waktu',
                            prefixIcon: Icon(Icons.edit),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _descController,
                          decoration: const InputDecoration(
                            labelText: 'Deskripsi',
                            hintText: 'Ceritakan apa yang Anda capai',
                            prefixIcon: Icon(Icons.description),
                          ),
                          maxLines: 3,
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedCategory,
                          decoration: const InputDecoration(
                            labelText: 'Kategori',
                            prefixIcon: Icon(Icons.category),
                          ),
                          items: _categories.map((final cat) {
                            return DropdownMenuItem(
                              value: cat,
                              child: Text(cat.toUpperCase()),
                            );
                          }).toList(),
                          onChanged: (final val) =>
                              setState(() => _selectedCategory = val!),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              'Skor Mood: $_moodScore / 5',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Slider(
                                value: _moodScore.toDouble(),
                                min: 1,
                                max: 5,
                                divisions: 4,
                                label: '$_moodScore',
                                onChanged: (final val) =>
                                    setState(() => _moodScore = val.round()),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 56,
                          child: ElevatedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () => context.read<MicroWinBloc>().add(
                                    CreateMicroWinRequested(
                                        employeeId: '',
                                        date: DateTime.now(),
                                        title: _titleController.text,
                                        description: _descController.text,
                                        category: _selectedCategory,
                                        moodScore: _moodScore,
                                      ),
                                  ),
                            icon: const Icon(Icons.add),
                            label: const Text('Catat Micro-Win'),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 600.ms),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () => context.read<MicroWinBloc>().add(
                              LoadMicroWinSummaryRequested(
                                employeeId: '',
                                periodStart: DateTime.now().subtract(
                                  const Duration(days: 7),
                                ),
                                periodEnd: DateTime.now(),
                              ),
                            ),
                      icon: const Icon(Icons.insert_chart),
                      label: const Text('Lihat Ringkasan Mingguan'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: const BorderSide(color: AppColors.primary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
