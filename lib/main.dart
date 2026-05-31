import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MoodRecommenderApp());
}

class MoodRecommenderApp extends StatelessWidget {
  const MoodRecommenderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData.dark();

    return MaterialApp(
      title: 'Mood-Based Music & Activity Recommender',
      debugShowCheckedModeBanner: false,
      theme: baseTheme.copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4ADE80),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF08111F),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
        ),
        textTheme: baseTheme.textTheme.copyWith(
          displaySmall: baseTheme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -1.1,
          ),
          headlineMedium: baseTheme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
          ),
          titleLarge: baseTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          titleMedium: baseTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: baseTheme.textTheme.bodyLarge?.copyWith(height: 1.45),
          bodyMedium: baseTheme.textTheme.bodyMedium?.copyWith(height: 1.45),
        ),
      ),
      home: const MoodRecommenderHome(),
    );
  }
}

enum Mood {
  energized,
  calm,
  focused,
  stressed,
  lowEnergy,
  creative,
  social,
  sleepy,
}

enum RecommendationType { music, exercise, activity }

class Recommendation {
  const Recommendation({
    required this.title,
    required this.type,
    required this.description,
    required this.why,
    required this.duration,
    required this.icon,
  });

  final String title;
  final RecommendationType type;
  final String description;
  final String why;
  final String duration;
  final IconData icon;
}

extension MoodX on Mood {
  String get label {
    switch (this) {
      case Mood.energized:
        return 'Energized';
      case Mood.calm:
        return 'Calm';
      case Mood.focused:
        return 'Focused';
      case Mood.stressed:
        return 'Stressed';
      case Mood.lowEnergy:
        return 'Low energy';
      case Mood.creative:
        return 'Creative';
      case Mood.social:
        return 'Social';
      case Mood.sleepy:
        return 'Sleepy';
    }
  }

  String get headline {
    switch (this) {
      case Mood.energized:
        return 'Turn extra energy into momentum.';
      case Mood.calm:
        return 'Keep the pace soft and steady.';
      case Mood.focused:
        return 'Protect attention with low-friction picks.';
      case Mood.stressed:
        return 'Start with a quick nervous-system reset.';
      case Mood.lowEnergy:
        return 'Choose gentle momentum, not pressure.';
      case Mood.creative:
        return 'Leave room for fresh connections.';
      case Mood.social:
        return 'Lean into connection and shared rhythm.';
      case Mood.sleepy:
        return 'Wind down without forcing a big task.';
    }
  }

  String get summary {
    switch (this) {
      case Mood.energized:
        return 'Use upbeat music, brisk movement, and quick wins to channel extra energy into something useful.';
      case Mood.calm:
        return 'Light music, slow stretches, and low-noise activities help you stay balanced and centered.';
      case Mood.focused:
        return 'Low-distraction audio and simple routines make it easier to start, stay on task, and finish strong.';
      case Mood.stressed:
        return 'These picks are designed to reduce tension first, then give you a small win so the day feels more manageable.';
      case Mood.lowEnergy:
        return 'Gentle audio and tiny actions can get you moving without draining the little energy you have.';
      case Mood.creative:
        return 'This set is tuned for inspiration, open thinking, and a looser structure that makes ideas flow.';
      case Mood.social:
        return 'Pick options that connect you with people or give your day a more shared, upbeat rhythm.';
      case Mood.sleepy:
        return 'Keep everything soft and short so you can recharge instead of pushing too hard.';
    }
  }

  IconData get icon {
    switch (this) {
      case Mood.energized:
        return Icons.flash_on_rounded;
      case Mood.calm:
        return Icons.spa_rounded;
      case Mood.focused:
        return Icons.center_focus_strong_rounded;
      case Mood.stressed:
        return Icons.self_improvement_rounded;
      case Mood.lowEnergy:
        return Icons.battery_3_bar_rounded;
      case Mood.creative:
        return Icons.palette_rounded;
      case Mood.social:
        return Icons.groups_rounded;
      case Mood.sleepy:
        return Icons.dark_mode;
    }
  }

  Color get color {
    switch (this) {
      case Mood.energized:
        return const Color(0xFFFFA24A);
      case Mood.calm:
        return const Color(0xFF4DD0E1);
      case Mood.focused:
        return const Color(0xFF5C7CFA);
      case Mood.stressed:
        return const Color(0xFF20C997);
      case Mood.lowEnergy:
        return const Color(0xFF8E9AAF);
      case Mood.creative:
        return const Color(0xFFFF7A59);
      case Mood.social:
        return const Color(0xFFEA7C88);
      case Mood.sleepy:
        return const Color(0xFF8BA3C7);
    }
  }
}

extension RecommendationTypeX on RecommendationType {
  String get label {
    switch (this) {
      case RecommendationType.music:
        return 'Music';
      case RecommendationType.exercise:
        return 'Exercise';
      case RecommendationType.activity:
        return 'Activity';
    }
  }

  IconData get icon {
    switch (this) {
      case RecommendationType.music:
        return Icons.music_note_rounded;
      case RecommendationType.exercise:
        return Icons.directions_run_rounded;
      case RecommendationType.activity:
        return Icons.auto_awesome_rounded;
    }
  }

  Color get color {
    switch (this) {
      case RecommendationType.music:
        return const Color(0xFF38BDF8);
      case RecommendationType.exercise:
        return const Color(0xFF4ADE80);
      case RecommendationType.activity:
        return const Color(0xFFF59E0B);
    }
  }
}

class MoodRecommenderHome extends StatefulWidget {
  const MoodRecommenderHome({super.key});

  @override
  State<MoodRecommenderHome> createState() => _MoodRecommenderHomeState();
}

class _MoodRecommenderHomeState extends State<MoodRecommenderHome> {
  final Random _random = Random();
  Mood _selectedMood = Mood.focused;

  void _shuffleMood() {
    final options = Mood.values.where((mood) => mood != _selectedMood).toList();
    if (options.isEmpty) {
      return;
    }

    setState(() {
      _selectedMood = options[_random.nextInt(options.length)];
    });
  }

  void _saveRecommendation(Recommendation recommendation) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${recommendation.title} added to your mood plan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mood = _selectedMood;
    final recommendations = _recommendationsFor(mood);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Mood-Based Recommender'),
        actions: [
          IconButton(
            onPressed: _shuffleMood,
            icon: const Icon(Icons.shuffle_rounded),
            tooltip: 'Shuffle mood',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _shuffleMood,
        icon: const Icon(Icons.auto_awesome_rounded),
        label: const Text('Try another mood'),
      ),
      body: Stack(
        children: [
          _MoodBackdrop(moodColor: mood.color),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                20,
                kToolbarHeight + 20,
                20,
                120,
              ),
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: _MoodHeroCard(
                    key: ValueKey(mood),
                    mood: mood,
                    onShuffle: _shuffleMood,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Choose your mood',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: Mood.values
                      .map(
                        (item) => _MoodChip(
                          mood: item,
                          selected: item == mood,
                          onSelected: () {
                            setState(() {
                              _selectedMood = item;
                            });
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 22),
                _SectionHeader(
                  title: 'Tailored suggestions',
                  subtitle:
                      '${recommendations.length} options for ${mood.label.toLowerCase()}',
                ),
                const SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: Column(
                    key: ValueKey<String>(mood.name),
                    children: [
                      for (var i = 0; i < recommendations.length; i++)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: i == recommendations.length - 1 ? 0 : 12,
                          ),
                          child: RecommendationCard(
                            recommendation: recommendations[i],
                            onSave: () => _saveRecommendation(recommendations[i]),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                _FooterNote(
                  mood: mood,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MoodBackdrop extends StatelessWidget {
  const _MoodBackdrop({required this.moodColor});

  final Color moodColor;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF0D1426),
                    Color(0xFF08111F),
                    Color(0xFF060B15),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -110,
            right: -70,
            child: _GlowBlob(
              color: moodColor.withValues(alpha: 0.30),
              size: 240,
            ),
          ),
          Positioned(
            top: 180,
            left: -90,
            child: _GlowBlob(
              color: Colors.white.withValues(alpha: 0.05),
              size: 200,
            ),
          ),
          Positioned(
            bottom: 130,
            right: -70,
            child: _GlowBlob(
              color: const Color(0xFF38BDF8).withValues(alpha: 0.10),
              size: 180,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0.0)],
        ),
      ),
    );
  }
}

class _MoodHeroCard extends StatelessWidget {
  const _MoodHeroCard({
    super.key,
    required this.mood,
    required this.onShuffle,
  });

  final Mood mood;
  final VoidCallback onShuffle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            mood.color.withValues(alpha: 0.28),
            const Color(0xFF101826).withValues(alpha: 0.98),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        boxShadow: [
          BoxShadow(
            color: mood.color.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: mood.color.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(mood.icon, color: mood.color, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current mood',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: Colors.white70,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        mood.label,
                        style: theme.textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: onShuffle,
                  icon: const Icon(Icons.shuffle_rounded),
                  label: const Text('Shuffle'),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(mood.headline, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              mood.summary,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _MoodTag(
                  icon: Icons.music_note_rounded,
                  label: 'Music first',
                ),
                _MoodTag(
                  icon: Icons.directions_run_rounded,
                  label: 'Move when needed',
                ),
                _MoodTag(
                  icon: Icons.auto_awesome_rounded,
                  label: 'Small resets',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodChip extends StatelessWidget {
  const _MoodChip({
    required this.mood,
    required this.selected,
    required this.onSelected,
  });

  final Mood mood;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final color = mood.color;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      avatar: Icon(
        mood.icon,
        size: 16,
        color: selected ? Colors.white : color,
      ),
      label: Text(mood.label),
      selectedColor: color.withValues(alpha: 0.24),
      backgroundColor: const Color(0xFF101826),
      side: BorderSide(
        color: selected ? color.withValues(alpha: 0.75) : Colors.white.withValues(alpha: 0.10),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
      ),
      labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: selected ? Colors.white : Colors.white70,
            fontWeight: FontWeight.w700,
          ),
    );
  }
}

class _MoodTag extends StatelessWidget {
  const _MoodTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white70),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white70,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class RecommendationCard extends StatelessWidget {
  const RecommendationCard({
    super.key,
    required this.recommendation,
    required this.onSave,
  });

  final Recommendation recommendation;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final typeColor = recommendation.type.color;
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            typeColor.withValues(alpha: 0.18),
            const Color(0xFF101826).withValues(alpha: 0.98),
          ],
        ),
        border: Border.all(color: typeColor.withValues(alpha: 0.28)),
        boxShadow: [
          BoxShadow(
            color: typeColor.withValues(alpha: 0.12),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: typeColor.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(recommendation.icon, color: typeColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recommendation.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${recommendation.type.label} • ${recommendation.duration}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                _TypePill(
                  label: recommendation.type.label,
                  color: typeColor,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              recommendation.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.92),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome_rounded, size: 18, color: typeColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      recommendation.why,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _MiniStat(
                  icon: Icons.schedule_rounded,
                  label: recommendation.duration,
                ),
                const SizedBox(width: 10),
                _MiniStat(
                  icon: Icons.favorite_border_rounded,
                  label: 'Mood match',
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: onSave,
                  style: TextButton.styleFrom(
                    foregroundColor: typeColor,
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TypePill extends StatelessWidget {
  const _TypePill({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Colors.white70),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.white70,
                ),
          ),
        ],
      ),
    );
  }
}

class _FooterNote extends StatelessWidget {
  const _FooterNote({required this.mood});

  final Mood mood;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Text(
        'Designed for mental wellness and productivity. '
        'Your current mood is ${mood.label.toLowerCase()}, so the app keeps suggestions simple, practical, and easy to act on.',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white70,
            ),
      ),
    );
  }
}

List<Recommendation> _recommendationsFor(Mood mood) {
  switch (mood) {
    case Mood.energized:
      return const [
        Recommendation(
          title: 'Pulse Up Mix',
          type: RecommendationType.music,
          description:
              'A high-tempo playlist with clean beats to help you turn extra energy into forward motion.',
          why: 'Fast rhythms can make that restless feeling feel useful instead of distracting.',
          duration: '15 min',
          icon: Icons.queue_music_rounded,
        ),
        Recommendation(
          title: 'Power Walk Intervals',
          type: RecommendationType.exercise,
          description:
              'A short burst of walking with a few faster intervals to burn off excess energy.',
          why: 'Movement gives your body a job and makes it easier to settle into the next task.',
          duration: '12 min',
          icon: Icons.directions_walk_rounded,
        ),
        Recommendation(
          title: 'Brain Dump Sprint',
          type: RecommendationType.activity,
          description:
              'Write down everything on your mind, then circle the one thing worth doing first.',
          why: 'A quick dump clears mental clutter and turns scattered energy into a plan.',
          duration: '5 min',
          icon: Icons.edit_note_rounded,
        ),
      ];
    case Mood.calm:
      return const [
        Recommendation(
          title: 'Soft Ambient Drift',
          type: RecommendationType.music,
          description:
              'Gentle ambient or lo-fi audio that keeps the background quiet without feeling empty.',
          why: 'Low-volume music helps you stay settled while still giving the room some texture.',
          duration: '20 min',
          icon: Icons.graphic_eq_rounded,
        ),
        Recommendation(
          title: 'Slow Stretch Flow',
          type: RecommendationType.exercise,
          description:
              'A short sequence of neck rolls, shoulder openers, and hip stretches at an easy pace.',
          why: 'Slow movement keeps the body relaxed and can reduce tension from sitting or scrolling.',
          duration: '8 min',
          icon: Icons.self_improvement_rounded,
        ),
        Recommendation(
          title: 'Tea and Journal Reset',
          type: RecommendationType.activity,
          description:
              'Make a warm drink, then write three lines about what feels good right now.',
          why: 'A simple ritual gives your mind a soft landing and helps you notice what is steady.',
          duration: '10 min',
          icon: Icons.emoji_emotions_rounded,
        ),
      ];
    case Mood.focused:
      return const [
        Recommendation(
          title: 'Instrumental Focus Loop',
          type: RecommendationType.music,
          description:
              'A no-lyrics playlist with steady rhythm for deep work, study, or clean concentration.',
          why: 'Removing words reduces distraction and makes it easier to stay in the task.',
          duration: '30 min',
          icon: Icons.headphones_rounded,
        ),
        Recommendation(
          title: 'Pomodoro Break Walk',
          type: RecommendationType.exercise,
          description:
              'A brisk walk between work blocks to refresh your brain without losing momentum.',
          why: 'Short movement breaks help attention recover so the next work sprint feels easier.',
          duration: '10 min',
          icon: Icons.directions_run_rounded,
        ),
        Recommendation(
          title: 'Single-Task Setup',
          type: RecommendationType.activity,
          description:
              'Close extra tabs, set one clear goal, and put your phone out of reach.',
          why: 'A clean environment makes it much easier to start and stay on one priority.',
          duration: '5 min',
          icon: Icons.filter_alt_rounded,
        ),
      ];
    case Mood.stressed:
      return const [
        Recommendation(
          title: 'Piano Breather',
          type: RecommendationType.music,
          description:
              'Soft piano or acoustic music that lowers intensity without making the mood heavy.',
          why: 'Calmer audio can reduce the sense of overload and create a more stable starting point.',
          duration: '12 min',
          icon: Icons.music_note_rounded,
        ),
        Recommendation(
          title: 'Box Breathing Reset',
          type: RecommendationType.exercise,
          description:
              'Breathe in, hold, breathe out, and hold again while rolling your shoulders slowly.',
          why: 'Breathing patterns help the body downshift before you try to solve anything.',
          duration: '4 min',
          icon: Icons.air_rounded,
        ),
        Recommendation(
          title: 'Grounding Walk',
          type: RecommendationType.activity,
          description:
              'Step outside and notice five things you can see, four you can feel, and three you can hear.',
          why: 'Grounding brings attention back to the present so stress does not take over the whole moment.',
          duration: '6 min',
          icon: Icons.landscape_rounded,
        ),
      ];
    case Mood.lowEnergy:
      return const [
        Recommendation(
          title: 'Feel-Good Lift',
          type: RecommendationType.music,
          description:
              'A gentle but upbeat playlist that adds a little spark without feeling overwhelming.',
          why: 'A small lift in tempo can make the next step feel less heavy.',
          duration: '15 min',
          icon: Icons.play_circle_fill_rounded,
        ),
        Recommendation(
          title: 'Desk Mobility Reset',
          type: RecommendationType.exercise,
          description:
              'Shoulder circles, calf raises, and a few full-body reaches to wake things up slowly.',
          why: 'Tiny movements are easier to start when energy is low and can still improve how you feel.',
          duration: '6 min',
          icon: Icons.accessibility_new_rounded,
        ),
        Recommendation(
          title: 'Tiny Win List',
          type: RecommendationType.activity,
          description:
              'Write one task that takes less than five minutes, then do only that.',
          why: 'Very small wins build momentum without asking for a full burst of motivation.',
          duration: '5 min',
          icon: Icons.task_alt_rounded,
        ),
      ];
    case Mood.creative:
      return const [
        Recommendation(
          title: 'Indie Discovery Flow',
          type: RecommendationType.music,
          description:
              'A mix of indie, acoustic, and interesting sounds that invites new ideas without forcing them.',
          why: 'Slightly surprising music can help your brain make new connections.',
          duration: '25 min',
          icon: Icons.album_rounded,
        ),
        Recommendation(
          title: 'Free-Thought Walk',
          type: RecommendationType.exercise,
          description:
              'A walk without a podcast so your mind has space to wander and combine ideas.',
          why: 'Unstructured movement often helps ideas surface naturally.',
          duration: '18 min',
          icon: Icons.directions_walk_rounded,
        ),
        Recommendation(
          title: 'Idea Sketch Sprint',
          type: RecommendationType.activity,
          description:
              'Grab paper or a notes app and dump rough ideas, doodles, titles, or fragments for ten minutes.',
          why: 'Low-pressure creation is better than waiting for the perfect idea to arrive.',
          duration: '10 min',
          icon: Icons.draw_rounded,
        ),
      ];
    case Mood.social:
      return const [
        Recommendation(
          title: 'Singalong Queue',
          type: RecommendationType.music,
          description:
              'A feel-good playlist with familiar tracks that makes the day feel a little more shared.',
          why: 'Familiar songs can boost energy and help you feel more connected.',
          duration: '20 min',
          icon: Icons.queue_music_rounded,
        ),
        Recommendation(
          title: 'Partner Stretch',
          type: RecommendationType.exercise,
          description:
              'A short stretch routine you can do with a friend, roommate, or coworker.',
          why: 'Shared movement keeps the activity light while still adding a social spark.',
          duration: '8 min',
          icon: Icons.group_rounded,
        ),
        Recommendation(
          title: 'Reach Out',
          type: RecommendationType.activity,
          description:
              'Message someone you like, plan coffee, or send a quick check-in to keep the connection warm.',
          why: 'Small social actions often lead to better momentum than waiting for a perfect plan.',
          duration: '5 min',
          icon: Icons.chat_bubble_outline_rounded,
        ),
      ];
    case Mood.sleepy:
      return const [
        Recommendation(
          title: 'Acoustic Wind-Down',
          type: RecommendationType.music,
          description:
              'Soft acoustic or instrumental music that helps your body slow down instead of rev up.',
          why: 'A gentler soundscape can make the transition toward rest feel smoother.',
          duration: '20 min',
          icon: Icons.nightlight_round_rounded,
        ),
        Recommendation(
          title: 'Bedside Mobility',
          type: RecommendationType.exercise,
          description:
              'Slow stretches for your neck, back, and legs to ease stiffness without waking you up too much.',
          why: 'Light movement can reduce stiffness while still honoring low energy.',
          duration: '5 min',
          icon: Icons.bedtime_rounded,
        ),
        Recommendation(
          title: 'Light Shutdown Routine',
          type: RecommendationType.activity,
          description:
              'Lower the lights, refill water, and prep one small thing for tomorrow.',
          why: 'A short shutdown routine makes it easier to rest with less mental noise.',
          duration: '7 min',
          icon: Icons.wb_sunny_outlined,
        ),
      ];
  }
}

