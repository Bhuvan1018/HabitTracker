import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CreateHabitPage extends StatefulWidget {
  const CreateHabitPage({super.key});

  @override
  State<CreateHabitPage> createState() => _CreateHabitPageState();
}

class _CreateHabitPageState extends State<CreateHabitPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  String _frequency = 'Daily';
  String _priority = 'Medium';
  String _category = 'Health';
  TimeOfDay? _targetTime;
  
  final List<String> _frequencies = ['Daily', 'Weekly'];
  final List<String> _priorities = ['Low', 'Medium', 'High'];
  final List<String> _categories = ['Health', 'Productivity', 'Learning', 'Fitness', 'Mindfulness', 'Social'];
  
  final Map<String, IconData> _categoryIcons = {
    'Health': Icons.favorite_outline,
    'Productivity': Icons.work_outline,
    'Learning': Icons.school_outlined,
    'Fitness': Icons.fitness_center_outlined,
    'Mindfulness': Icons.self_improvement_outlined,
    'Social': Icons.people_outline,
  };
  
  final Map<String, Color> _categoryColors = {
    'Health': Colors.red,
    'Productivity': Colors.blue,
    'Learning': Colors.purple,
    'Fitness': Colors.orange,
    'Mindfulness': Colors.green,
    'Social': Colors.pink,
  };

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Habit name is required';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _targetTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _targetTime = picked;
      });
    }
  }

  void _saveHabit() {
    if (!_formKey.currentState!.validate()) return;

    // TODO: Save to MobX store
    final habit = {
      'name': _nameController.text,
      'description': _descriptionController.text,
      'frequency': _frequency,
      'priority': _priority,
      'category': _category,
      'targetTime': _targetTime?.format(context),
    };

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Text('Habit "${_nameController.text}" created!'),
          ],
        ),
        backgroundColor: Colors.green,
      ),
    );

    // Navigate back
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Habit'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header illustration
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.colorScheme.primaryContainer,
                    theme.colorScheme.secondaryContainer,
                  ],
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.auto_awesome,
                    size: 64,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Build a Better You',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'One habit at a time',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            // Form
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Habit Name
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Habit Name',
                        hintText: 'e.g., Morning Exercise',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.event_note_outlined),
                      ),
                      validator: _validateName,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                    const SizedBox(height: 20),
                    
                    // Description
                    TextFormField(
                      controller: _descriptionController,
                      decoration: InputDecoration(
                        labelText: 'Description (Optional)',
                        hintText: 'What does this habit mean to you?',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.description_outlined),
                      ),
                      maxLines: 3,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                    const SizedBox(height: 24),
                    
                    // Category Selection
                    Text(
                      'Category',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _categories.map((category) {
                        final isSelected = category == _category;
                        return ChoiceChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _categoryIcons[category],
                                size: 18,
                                color: isSelected ? Colors.white : _categoryColors[category],
                              ),
                              const SizedBox(width: 4),
                              Text(category),
                            ],
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _category = category;
                            });
                          },
                          selectedColor: _categoryColors[category],
                          backgroundColor: _categoryColors[category]?.withOpacity(0.1),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : _categoryColors[category],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Frequency
                    Text(
                      'Frequency',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<String>(
                      segments: _frequencies.map((freq) {
                        return ButtonSegment<String>(
                          value: freq,
                          label: Text(freq),
                          icon: Icon(freq == 'Daily' ? Icons.today : Icons.calendar_view_week),
                        );
                      }).toList(),
                      selected: {_frequency},
                      onSelectionChanged: (Set<String> newSelection) {
                        setState(() {
                          _frequency = newSelection.first;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    
                    // Priority
                    Text(
                      'Priority',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: _priorities.map((priority) {
                        final isSelected = priority == _priority;
                        Color priorityColor = priority == 'High' 
                            ? Colors.red 
                            : priority == 'Medium' 
                                ? Colors.orange 
                                : Colors.green;
                        
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: FilterChip(
                              label: Center(child: Text(priority)),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _priority = priority;
                                });
                              },
                              selectedColor: priorityColor.withOpacity(0.2),
                              checkmarkColor: priorityColor,
                              side: BorderSide(
                                color: isSelected ? priorityColor : Colors.grey.shade300,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Target Time
                    Text(
                      'Target Time (Optional)',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: _selectTime,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.access_time, color: theme.colorScheme.primary),
                            const SizedBox(width: 12),
                            Text(
                              _targetTime != null 
                                  ? _targetTime!.format(context)
                                  : 'Set reminder time',
                              style: theme.textTheme.bodyLarge,
                            ),
                            const Spacer(),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // Create Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton.icon(
                        onPressed: _saveHabit,
                        icon: const Icon(Icons.add_circle_outline),
                        label: const Text('Create Habit'),
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
