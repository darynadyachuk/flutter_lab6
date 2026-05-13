import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../models/grade.dart';
import '../models/grade_type.dart';
import '../widgets/subject_card.dart';
import 'subject_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Subject> _subjects;

  @override
  void initState() {
    super.initState();
    _subjects = [
      Subject(
        id: 1,
        name: 'Web Accessibility',
        icon: '📘',
        grades: [
          Grade(
            id: 1,
            score: 95,
            type: GradeType.exam,
            description: 'Midterm',
            date: DateTime.now(),
          ),
          Grade(
            id: 2,
            score: 88,
            type: GradeType.quiz,
            description: 'Quiz 1',
            date: DateTime.now(),
          ),
          Grade(
            id: 3,
            score: 92,
            type: GradeType.homework,
            description: 'Presentation 1',
            date: DateTime.now(),
          ),
        ],
      ),
      Subject(
        id: 2,
        name: 'Data Science',
        icon: '💻',
        grades: [
          Grade(
            id: 4,
            score: 100,
            type: GradeType.exam,
            description: 'Final Project',
            date: DateTime.now(),
          ),
          Grade(
            id: 5,
            score: 95,
            type: GradeType.quiz,
            description: 'Dart Basics',
            date: DateTime.now(),
          ),
        ],
      ),
      Subject(
        id: 3,
        name: 'GameDev',
        icon: '📗',
        grades: [
          Grade(
            id: 6,
            score: 70,
            type: GradeType.exam,
            description: 'something',
            date: DateTime.now(),
          ),
          Grade(
            id: 7,
            score: 65,
            type: GradeType.quiz,
            description: 'Quiz 1',
            date: DateTime.now(),
          ),
        ],
      ),
    ];
  }

  double get _overallAverage {
    if (_subjects.isEmpty) return 0.0;
    final subjectsWithGrades = _subjects
        .where((s) => s.grades.isNotEmpty)
        .toList();
    if (subjectsWithGrades.isEmpty) return 0.0;

    final sum = subjectsWithGrades.fold(0.0, (sum, s) => sum + s.average);
    return sum / subjectsWithGrades.length;
  }

  Map<String, int> get _statistics {
    final stats = {'Excellent': 0, 'Good': 0, 'Satisfactory': 0, 'Poor': 0};
    for (final subject in _subjects) {
      for (final grade in subject.grades) {
        final status = _getGradeStatus(grade.score);
        stats[status] = (stats[status] ?? 0) + 1;
      }
    }
    return stats;
  }

  String _getGradeStatus(double score) {
    if (score >= 90) return 'Excellent';
    if (score >= 75) return 'Good';
    if (score >= 60) return 'Satisfactory';
    return 'Poor';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Grades'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.blue[50],
            child: Column(
              children: [
                Text(
                  'Overall Average',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Text(
                  _overallAverage.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return Icon(
                      index < (_overallAverage / 20).floor()
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                    );
                  }),
                ),
                Text(
                  _overallAverage >= 90 ? 'Excellent!' : 'Keep it up!',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  'Excellent',
                  _statistics['Excellent']!,
                  Icons.sentiment_very_satisfied,
                  Colors.green,
                ),
                _buildStatItem(
                  'Good',
                  _statistics['Good']!,
                  Icons.sentiment_satisfied,
                  Colors.blue,
                ),
                _buildStatItem(
                  'Satisfactory',
                  _statistics['Satisfactory']!,
                  Icons.sentiment_neutral,
                  Colors.orange,
                ),
                _buildStatItem(
                  'Poor',
                  _statistics['Poor']!,
                  Icons.sentiment_very_dissatisfied,
                  Colors.red,
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Subjects',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _subjects.length,
              itemBuilder: (context, index) {
                return SubjectCard(
                  subject: _subjects[index],
                  onTap: () => _navigateToSubjectDetails(_subjects[index]),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddSubjectDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatItem(String label, int count, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          Text(
            '$count',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Icon(icon, color: color, size: 24),
        ],
      ),
    );
  }

  void _showAddSubjectDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Subject'),
        content: const Text(
          'Here you can add a logic to create a new subject.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _navigateToSubjectDetails(Subject subject) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (context) => SubjectDetailsScreen(subject: subject),
          ),
        )
        .then((_) {
          setState(() {});
        });
  }
}
