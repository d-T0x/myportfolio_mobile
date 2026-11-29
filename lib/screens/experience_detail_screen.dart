import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              experience.title,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            // Wrap(
            //   spacing: 8,
            //   runSpacing: 4,
            //   crossAxisAlignment: WrapCrossAlignment.center,
            //   children: [
            //     Chip(label: Text(experience.category.toUpperCase())),
            //     Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         const Icon(Icons.calendar_today, size: 16),
            //         const SizedBox(width: 4),
            //         Text(experience.createdAt, style: textTheme.bodyMedium),
            //       ],
            //     ),
            //   ],
            // ),
            const Divider(height: 24),
            Text(
              'Description',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(experience.description, style: textTheme.bodyLarge),
            const SizedBox(height: 16),
            Text(
              'Programs / Tech Stack',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(experience.skills, style: textTheme.bodyLarge),
            const SizedBox(height: 16),
            Text(
              'Experience experience',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
