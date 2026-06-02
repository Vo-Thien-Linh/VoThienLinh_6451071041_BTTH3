import 'package:baitap3/app/app_routes.dart';
import 'package:baitap3/data/profile_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, String> _profileData = defaultProfileData;
  final Set<String> _expandedSections = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Material(
            elevation: 1,
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(24),
            clipBehavior: Clip.antiAlias,
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (_isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 18),
                      child: Column(
                        children: [
                          _Header(
                            title: 'Profile',
                            onBack: () => Navigator.maybePop(context),
                          ),
                          const SizedBox(height: 12),
                          const _AvatarBlock(
                            name: 'Võ Thiện Linh',
                            email: '6451071041@st.utc2.edu.vn',
                          ),
                          const SizedBox(height: 20),
                          _SectionList(
                            children: [
                              _ProfileSectionCard(
                                title: 'About me',
                                iconUrl: 'assets/icon/Icon_About_me.svg',
                                isExpanded: _isExpanded(AppRoutes.aboutMe),
                                onToggle: () =>
                                    _toggleSection(AppRoutes.aboutMe),
                                onAction: _openAboutMeEditor,
                                child: _TextInfoBlock(
                                  text: _profileValue('about_me'),
                                  onEdit: _openAboutMeEditor,
                                ),
                              ),
                              _ProfileSectionCard(
                                title: 'Work experience',
                                iconUrl: 'assets/icon/Icon_Work_experience.svg',
                                actionIconUrl: 'assets/icon/Add.svg',
                                isExpanded: _isExpanded(
                                  AppRoutes.workExperience,
                                ),
                                onToggle: () =>
                                    _toggleSection(AppRoutes.workExperience),
                                onAction: () =>
                                    _openEditor(AppRoutes.workExperience),
                                child: _InfoBlock(
                                  title: _profileValue('work_title'),
                                  lines: [
                                    _profileValue('work_company'),
                                    _profileValue('work_period'),
                                  ],
                                  onEdit: () =>
                                      _openEditor(AppRoutes.workExperience),
                                ),
                              ),
                              _ProfileSectionCard(
                                title: 'Education',
                                iconUrl: 'assets/icon/Icon_Education.svg',
                                actionIconUrl: 'assets/icon/Add.svg',
                                isExpanded: _isExpanded(AppRoutes.education),
                                onToggle: () =>
                                    _toggleSection(AppRoutes.education),
                                onAction: () =>
                                    _openEditor(AppRoutes.education),
                                child: _InfoBlock(
                                  title: _profileValue('education_title'),
                                  lines: [
                                    _profileValue('education_school'),
                                    _profileValue('education_period'),
                                  ],
                                  onEdit: () =>
                                      _openEditor(AppRoutes.education),
                                ),
                              ),
                              _ProfileSectionCard(
                                title: 'Skill',
                                iconUrl: 'assets/icon/Icon_Skill.svg',
                                actionIconUrl: 'assets/icon/Add.svg',
                                isExpanded: _isExpanded(AppRoutes.skill),
                                onToggle: () => _toggleSection(AppRoutes.skill),
                                onAction: () => _openEditor(AppRoutes.skill),
                                child: Column(
                                  children: [
                                    _ChipRow(labels: _profileList('skills')),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        TextButton(
                                          onPressed: () =>
                                              _openEditor(AppRoutes.skill),
                                          child: const Text('See more'),
                                        ),
                                        const Spacer(),
                                        _ActionIconButton(
                                          iconUrl: 'assets/icon/Edit.svg',
                                          onPressed: () =>
                                              _openEditor(AppRoutes.skill),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              _ProfileSectionCard(
                                title: 'Language',
                                iconUrl: 'assets/icon/Icon_Appreciation.svg',
                                actionIconUrl: 'assets/icon/Add.svg',
                                isExpanded: _isExpanded(AppRoutes.language),
                                onToggle: () =>
                                    _toggleSection(AppRoutes.language),
                                onAction: () => _openEditor(AppRoutes.language),
                                child: Column(
                                  children: [
                                    _ChipRow(labels: _profileList('languages')),
                                    const SizedBox(height: 8),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: _ActionIconButton(
                                        iconUrl: 'assets/icon/Edit.svg',
                                        onPressed: () =>
                                            _openEditor(AppRoutes.language),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _ProfileSectionCard(
                                title: 'Appreciation',
                                iconUrl: 'assets/icon/Icon_Appreciation.svg',
                                actionIconUrl: 'assets/icon/Add.svg',
                                isExpanded: _isExpanded(AppRoutes.appreciation),
                                onToggle: () =>
                                    _toggleSection(AppRoutes.appreciation),
                                onAction: () =>
                                    _openEditor(AppRoutes.appreciation),
                                child: _InfoBlock(
                                  title: _profileValue('appreciation_title'),
                                  lines: [
                                    _profileValue('appreciation_role'),
                                    _profileValue('appreciation_year'),
                                  ],
                                  onEdit: () =>
                                      _openEditor(AppRoutes.appreciation),
                                ),
                              ),
                              _ProfileSectionCard(
                                title: 'Resume',
                                iconUrl: 'assets/icon/Icon_resume.svg',
                                actionIconUrl: 'assets/icon/Add.svg',
                                isExpanded: _isExpanded(AppRoutes.resume),
                                onToggle: () =>
                                    _toggleSection(AppRoutes.resume),
                                onAction: () => _openEditor(AppRoutes.resume),
                                child: _ResumeRow(
                                  title: _profileValue('resume_title'),
                                  meta: _profileValue('resume_meta'),
                                  onEdit: () => _openEditor(AppRoutes.resume),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: FilledButton(
                              onPressed: _saveCurrentProfile,
                              child: const Text('UPDATE'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openAboutMeEditor() async {
    final result = await Navigator.pushNamed<String>(
      context,
      AppRoutes.aboutMe,
      arguments: _profileValue('about_me'),
    );
    if (result == null) return;

    await _saveValues({'about_me': result});
  }

  Future<void> _openEditor(String routeName) async {
    final result = await Navigator.pushNamed<Map<String, String>>(
      context,
      routeName,
      arguments: _profileData,
    );
    if (result == null) return;

    await _saveValues(result);
  }

  Future<void> _loadProfile() async {
    final data = await ProfileDatabase.instance.loadProfile();
    if (!mounted) return;

    setState(() {
      _profileData = data;
      _isLoading = false;
    });
  }

  Future<void> _saveValues(Map<String, String> values) async {
    await ProfileDatabase.instance.saveProfileValues(values);
    if (!mounted) return;

    setState(() {
      _profileData = {..._profileData, ...values};
    });
    _showSavedMessage();
  }

  Future<void> _saveCurrentProfile() async {
    await ProfileDatabase.instance.saveProfileValues(_profileData);
    if (!mounted) return;

    _showSavedMessage();
  }

  void _showSavedMessage() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Saved to SQLite')));
  }

  String _profileValue(String key) {
    return _profileData[key] ?? defaultProfileData[key] ?? '';
  }

  List<String> _profileList(String key) {
    return _profileValue(key)
        .split(',')
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .toList();
  }

  bool _isExpanded(String sectionKey) {
    return _expandedSections.contains(sectionKey);
  }

  void _toggleSection(String sectionKey) {
    setState(() {
      if (_expandedSections.contains(sectionKey)) {
        _expandedSections.remove(sectionKey);
      } else {
        _expandedSections.add(sectionKey);
      }
    });
  }
}

class _ProfileSectionCard extends StatelessWidget {
  final String title;
  final String iconUrl;
  final String actionIconUrl;
  final bool isExpanded;
  final VoidCallback onToggle;
  final VoidCallback onAction;
  final Widget child;

  const _ProfileSectionCard({
    required this.title,
    required this.iconUrl,
    this.actionIconUrl = 'assets/icon/Add.svg',
    required this.isExpanded,
    required this.onToggle,
    required this.onAction,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onToggle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
              child: Row(
                children: [
                  SvgPicture.asset(iconUrl, width: 22, height: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  _ActionIconButton(
                    iconUrl: actionIconUrl,
                    onPressed: isExpanded ? onAction : onToggle,
                  ),
                ],
              ),
            ),
            if (isExpanded) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Divider(
                  height: 1,
                  color: colorScheme.surfaceContainerHighest,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                child: child,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String title;
  final List<String> lines;
  final VoidCallback onEdit;

  const _InfoBlock({
    required this.title,
    required this.lines,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              for (final line in lines)
                Text(
                  line,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
            ],
          ),
        ),
        _ActionIconButton(iconUrl: 'assets/icon/Edit.svg', onPressed: onEdit),
      ],
    );
  }
}

class _TextInfoBlock extends StatelessWidget {
  final String text;
  final VoidCallback onEdit;

  const _TextInfoBlock({required this.text, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.35,
            ),
          ),
        ),
        _ActionIconButton(iconUrl: 'assets/icon/Edit.svg', onPressed: onEdit),
      ],
    );
  }
}

class _ChipRow extends StatelessWidget {
  final List<String> labels;

  const _ChipRow({required this.labels});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: labels
          .map(
            (label) => DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ResumeRow extends StatelessWidget {
  final String title;
  final String meta;
  final VoidCallback onEdit;

  const _ResumeRow({
    required this.title,
    required this.meta,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.picture_as_pdf, color: Colors.red, size: 24),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                meta,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        _ActionIconButton(iconUrl: 'assets/icon/Edit.svg', onPressed: onEdit),
        IconButton(
          onPressed: onEdit,
          icon: SvgPicture.asset(
            'assets/icon/Icon_Remove.svg',
            width: 22,
            height: 22,
          ),
          tooltip: 'Remove resume',
        ),
      ],
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  final String iconUrl;
  final VoidCallback onPressed;

  const _ActionIconButton({required this.iconUrl, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isEditIcon = iconUrl.endsWith('Edit.svg');

    return IconButton(
      constraints: const BoxConstraints.tightFor(width: 36, height: 36),
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      icon: isEditIcon
          ? const Icon(Icons.edit_outlined, color: Color(0xFFFF9228), size: 22)
          : SvgPicture.asset(iconUrl, width: 22, height: 22),
      tooltip: 'Edit',
    );
  }
}

class _Header extends StatelessWidget {
  final String title;
  final VoidCallback onBack;

  const _Header({required this.title, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: onBack,
              icon: SvgPicture.asset(
                'assets/icon/Back.svg',
                width: 20,
                height: 20,
              ),
              tooltip: 'Back',
            ),
          ),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _AvatarBlock extends StatelessWidget {
  final String name;
  final String email;

  const _AvatarBlock({required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 104,
          height: 104,
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: Image.asset('assets/images/logo.png'),
        ),
        const SizedBox(height: 10),
        Text(
          name,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(email, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _SectionList extends StatelessWidget {
  final List<Widget> children;

  const _SectionList({required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < children.length; i++) ...[
          children[i],
          if (i != children.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }
}
