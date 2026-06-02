import 'package:flutter/material.dart';

class AboutMePage extends StatefulWidget {
  final String initialValue;

  const AboutMePage({super.key, this.initialValue = ''});

  @override
  State<AboutMePage> createState() => _AboutMePageState();
}

class _AboutMePageState extends State<AboutMePage> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileSectionPage(
      title: 'About me',
      child: Column(
        children: [
          TextField(
            controller: _controller,
            maxLines: 8,
            minLines: 4,
            keyboardType: TextInputType.multiline,
            decoration: const InputDecoration(
              hintText: 'Write something about you',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              onPressed: () => Navigator.pop(context, _controller.text),
              child: const Text('SAVE'),
            ),
          ),
        ],
      ),
    );
  }
}

class SkillPage extends StatefulWidget {
  final Map<String, String> initialValues;

  const SkillPage({super.key, this.initialValues = const {}});

  @override
  State<SkillPage> createState() => _SkillPageState();
}

class _SkillPageState extends State<SkillPage> {
  late final List<TextEditingController> _skillControllers;

  @override
  void initState() {
    super.initState();
    final skills =
        (widget.initialValues['skills'] ??
                'Leadership,Teamwork,Visioner,Target oriented,Consistent,Good communication skills,English,Responsibility')
            .split(',')
            .map((skill) => skill.trim())
            .where((skill) => skill.isNotEmpty && !skill.startsWith('+'))
            .toList();

    _skillControllers = [
      for (final skill in skills) TextEditingController(text: skill),
      TextEditingController(),
    ];

    for (final controller in _skillControllers) {
      controller.addListener(_ensureTrailingEmptySkill);
    }
  }

  @override
  void dispose() {
    for (final controller in _skillControllers) {
      controller
        ..removeListener(_ensureTrailingEmptySkill)
        ..dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileSectionPage(
      title: 'Skill',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Add Skill',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (int i = 0; i < _skillControllers.length; i++)
                _SkillInputChip(
                  controller: _skillControllers[i],
                  highlighted: i == _skillControllers.length - 2,
                  onDeleted: () {
                    _removeSkillAt(i);
                  },
                ),
            ],
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: FilledButton(
                    onPressed: () {
                      final skills = _skillControllers
                          .map((controller) => controller.text.trim())
                          .where((skill) => skill.isNotEmpty)
                          .toList();
                      Navigator.pop(context, {'skills': skills.join(',')});
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF19006B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text('SAVE'),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF19006B),
                      side: const BorderSide(color: Color(0xFF19006B)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text('CLOSE'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _ensureTrailingEmptySkill() {
    final hasContentInLast = _skillControllers.last.text.trim().isNotEmpty;
    if (!hasContentInLast) return;

    setState(() {
      final controller = TextEditingController();
      controller.addListener(_ensureTrailingEmptySkill);
      _skillControllers.add(controller);
    });
  }

  void _removeSkillAt(int index) {
    if (_skillControllers.length == 1) {
      _skillControllers.first.clear();
      return;
    }

    setState(() {
      final removed = _skillControllers.removeAt(index);
      removed
        ..removeListener(_ensureTrailingEmptySkill)
        ..dispose();

      final hasEmptySkill = _skillControllers.any(
        (controller) => controller.text.trim().isEmpty,
      );
      if (!hasEmptySkill) {
        final controller = TextEditingController();
        controller.addListener(_ensureTrailingEmptySkill);
        _skillControllers.add(controller);
      }
    });
  }
}

class _SkillInputChip extends StatelessWidget {
  final TextEditingController controller;
  final bool highlighted;
  final VoidCallback onDeleted;

  const _SkillInputChip({
    required this.controller,
    required this.highlighted,
    required this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = highlighted
        ? const Color(0xFFFFA34A)
        : const Color(0xFFF3F1F7);
    final textColor = highlighted ? Colors.white : const Color(0xFF6D6684);
    final iconColor = highlighted ? Colors.white : const Color(0xFF1F173F);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IntrinsicWidth(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 56, maxWidth: 180),
                child: TextField(
                  controller: controller,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onDeleted,
              child: Icon(Icons.close, size: 16, color: iconColor),
            ),
          ],
        ),
      ),
    );
  }
}

class WorkExperiencePage extends StatelessWidget {
  final Map<String, String> initialValues;

  const WorkExperiencePage({super.key, this.initialValues = const {}});

  @override
  Widget build(BuildContext context) {
    return EditFormPage(
      title: 'Work experience',
      fields: const [
        EditField('work_title', 'Position'),
        EditField('work_company', 'Company'),
        EditField('work_period', 'Period'),
      ],
      initialValues: initialValues,
    );
  }
}

class EducationPage extends StatelessWidget {
  final Map<String, String> initialValues;

  const EducationPage({super.key, this.initialValues = const {}});

  @override
  Widget build(BuildContext context) {
    return EditFormPage(
      title: 'Education',
      fields: const [
        EditField('education_title', 'Major'),
        EditField('education_school', 'School'),
        EditField('education_period', 'Period'),
      ],
      initialValues: initialValues,
    );
  }
}

class LanguagePage extends StatelessWidget {
  final Map<String, String> initialValues;

  const LanguagePage({super.key, this.initialValues = const {}});

  @override
  Widget build(BuildContext context) {
    return EditFormPage(
      title: 'Language',
      fields: const [EditField('languages', 'Languages, separated by commas')],
      initialValues: initialValues,
    );
  }
}

class AppreciationPage extends StatelessWidget {
  final Map<String, String> initialValues;

  const AppreciationPage({super.key, this.initialValues = const {}});

  @override
  Widget build(BuildContext context) {
    return EditFormPage(
      title: 'Appreciation',
      fields: const [
        EditField('appreciation_title', 'Award name'),
        EditField('appreciation_role', 'Role'),
        EditField('appreciation_year', 'Year'),
      ],
      initialValues: initialValues,
    );
  }
}

class ResumePage extends StatelessWidget {
  final Map<String, String> initialValues;

  const ResumePage({super.key, this.initialValues = const {}});

  @override
  Widget build(BuildContext context) {
    return EditFormPage(
      title: 'Resume',
      fields: const [
        EditField('resume_title', 'File name'),
        EditField('resume_meta', 'Description'),
      ],
      initialValues: initialValues,
    );
  }
}

class EditField {
  final String key;
  final String label;

  const EditField(this.key, this.label);
}

class EditFormPage extends StatefulWidget {
  final String title;
  final List<EditField> fields;
  final Map<String, String> initialValues;

  const EditFormPage({
    super.key,
    required this.title,
    required this.fields,
    this.initialValues = const {},
  });

  @override
  State<EditFormPage> createState() => _EditFormPageState();
}

class _EditFormPageState extends State<EditFormPage> {
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = {
      for (final field in widget.fields)
        field.key: TextEditingController(
          text: widget.initialValues[field.key] ?? '',
        ),
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileSectionPage(
      title: widget.title,
      child: Column(
        children: [
          for (final field in widget.fields) ...[
            TextField(
              controller: _controllers[field.key],
              decoration: InputDecoration(
                labelText: field.label,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
          ],
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  _controllers.map(
                    (key, controller) => MapEntry(key, controller.text),
                  ),
                );
              },
              child: const Text('SAVE'),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileSectionPage extends StatelessWidget {
  final String title;
  final Widget child;

  const ProfileSectionPage({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Material(
            color: colorScheme.surface,
            elevation: 1,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
