import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'content.dart';

const ink = Color(0xffe9f0ec);
const muted = Color(0xffa8bbb3);
const mint = Color(0xff83efbe);
const background = Color(0xff0c1412);
const surface = Color(0xff141f1b);
const line = Color(0xff30433c);
const email = 'sarthakpatel50@gmail.com';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Sarthak Patel · Mobile Engineer',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: mint,
        brightness: Brightness.dark,
        primary: mint,
        surface: background,
        onSurface: ink,
      ),
      scaffoldBackgroundColor: background,
      dividerColor: line,
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: ink, fontSize: 16, height: 1.55),
      ),
    ),
    home: const PortfolioPage(),
  );
}

enum Section { top, work, career, contact }

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final anchors = {for (final section in Section.values) section: GlobalKey()};
  final scroll = ScrollController();
  PlatformFilter filter = PlatformFilter.all;

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void go(Section section) {
    final target = anchors[section]?.currentContext;
    if (target == null) return;
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    Scrollable.ensureVisible(
      target,
      duration: reducedMotion
          ? Duration.zero
          : const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> open(Uri uri) async {
    var opened = false;
    try {
      opened = await launchUrl(uri, webOnlyWindowName: uri.scheme == 'mailto' ? '_self' : '_blank');
    } catch (_) {
      // Keep a visible fallback if the browser refuses to open the link.
    }
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open the link. Contact: $email')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 760;
    final padding = width < 420 ? 18.0 : (compact ? 28.0 : 42.0);
    final visible = projects.where(
      (p) => filter == PlatformFilter.all || p.platform == filter,
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: line)),
              ),
              child: Frame(
                padding: padding,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  child: Row(
                    children: [
                      TextButton.icon(
                        onPressed: () => go(Section.top),
                        icon: const Icon(Icons.terminal_rounded, size: 19),
                        label: Text(
                          compact ? 'SP' : 'SARTHAK PATEL',
                          style: mono(ink, 13),
                        ),
                      ),
                      const Spacer(),
                      if (compact)
                        PopupMenuButton<Section>(
                          tooltip: 'Open navigation',
                          onSelected: go,
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: Section.work,
                              child: Text('Projects'),
                            ),
                            PopupMenuItem(
                              value: Section.career,
                              child: Text('Experience'),
                            ),
                            PopupMenuItem(
                              value: Section.contact,
                              child: Text('Contact'),
                            ),
                          ],
                        )
                      else ...[
                        TextButton(
                          onPressed: () => go(Section.work),
                          child: const Text('Projects'),
                        ),
                        TextButton(
                          onPressed: () => go(Section.career),
                          child: const Text('Experience'),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: () => go(Section.contact),
                          child: const Text('Contact'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Scrollbar(
                controller: scroll,
                child: SingleChildScrollView(
                  controller: scroll,
                  child: Frame(
                    padding: padding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          key: anchors[Section.top],
                          padding: EdgeInsets.only(
                            top: compact ? 48 : 88,
                            bottom: compact ? 55 : 88,
                          ),
                          child: HeroBlock(
                            compact: compact,
                            onWork: () => go(Section.work),
                            onContact: () => go(Section.contact),
                          ),
                        ),
                        const Divider(height: 1),
                        Padding(
                          key: anchors[Section.work],
                          padding: const EdgeInsets.symmetric(vertical: 50),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SectionHeading(
                                index: '01 / PROJECTS',
                                title: 'Selected work',
                                detail:
                                    'Production mobile apps across financial services, healthcare, and consumer products.',
                              ),
                              const SizedBox(height: 24),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final value in PlatformFilter.values)
                                    ChoiceChip(
                                      label: Text(value.label),
                                      selected: filter == value,
                                      onSelected: (selected) {
                                        if (selected)
                                          setState(() => filter = value);
                                      },
                                      showCheckmark: false,
                                      backgroundColor: surface,
                                      selectedColor: mint,
                                      labelStyle: TextStyle(
                                        color: filter == value
                                            ? background
                                            : ink,
                                      ),
                                      side: const BorderSide(color: line),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Semantics(
                                liveRegion: true,
                                child: Text(
                                  '${visible.length} projects',
                                  style: mono(muted, 12),
                                ),
                              ),
                              const SizedBox(height: 20),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final columns = constraints.maxWidth >= 920
                                      ? 3
                                      : (constraints.maxWidth >= 590 ? 2 : 1);
                                  final cardWidth =
                                      (constraints.maxWidth -
                                          14 * (columns - 1)) /
                                      columns;
                                  return Wrap(
                                    spacing: 14,
                                    runSpacing: 14,
                                    children: [
                                      for (final project in visible)
                                        SizedBox(
                                          width: cardWidth,
                                          child: ProjectCard(
                                            project: project,
                                            onOpen: () => showProject(project),
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        Padding(
                          key: anchors[Section.career],
                          padding: const EdgeInsets.symmetric(vertical: 50),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SectionHeading(
                                index: '02 / EXPERIENCE',
                                title: 'Career',
                                detail:
                                    'From native Swift development to leading production Flutter work.',
                              ),
                              const SizedBox(height: 22),
                              for (final item in experience) ...[
                                CareerRow(compact: compact, item: item),
                                const SizedBox(height: 12),
                              ],
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        Padding(
                          key: anchors[Section.contact],
                          padding: const EdgeInsets.symmetric(vertical: 50),
                          child: Panel(
                            padding: EdgeInsets.all(compact ? 20 : 34),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SectionHeading(
                                  index: '03 / CONTACT',
                                  title: 'Let’s talk mobile.',
                                  detail:
                                      'For senior mobile engineering roles or freelance Flutter and iOS projects.',
                                ),
                                const SizedBox(height: 14),
                                const SelectableText(
                                  email,
                                  style: TextStyle(color: muted),
                                ),
                                const SizedBox(height: 18),
                                Wrap(
                                  spacing: 12,
                                  runSpacing: 12,
                                  children: [
                                    FilledButton.icon(
                                      onPressed: () => open(
                                        Uri(scheme: 'mailto', path: email),
                                      ),
                                      icon: const Icon(Icons.mail_outline),
                                      label: const Text('Email me'),
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: () => open(
                                        Uri.parse(
                                          'https://www.linkedin.com/in/sarthak-patel-080591195',
                                        ),
                                      ),
                                      icon: const Icon(
                                        Icons.arrow_outward,
                                        size: 17,
                                      ),
                                      label: const Text('LinkedIn'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            spacing: 16,
                            runSpacing: 12,
                            children: [
                              Text(
                                'SARTHAK PATEL  /  AHMEDABAD, INDIA',
                                style: mono(muted, 11),
                              ),
                              Text(
                                'BUILT WITH FLUTTER WEB',
                                style: mono(mint, 11),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showProject(Project project) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(project.name),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(project.category, style: mono(mint, 12)),
              const SizedBox(height: 12),
              Text(project.description),
              if (project.name == 'Private Client Servicing') ...[
                const SizedBox(height: 16),
                const Text(
                  'Engineering focus',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Used GetX to narrow rebuilds and Azure API Management for API integration. Offline ledger access supports workflows when a network connection is unavailable.',
                ),
              ],
              const SizedBox(height: 16),
              Tags(tags: project.tags),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

TextStyle mono(Color color, double size) => TextStyle(
  color: color,
  fontSize: size,
  fontFamily: 'monospace',
  letterSpacing: 0.7,
  fontWeight: FontWeight.w600,
);

class Frame extends StatelessWidget {
  const Frame({required this.padding, required this.child, super.key});

  final double padding;
  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1260),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: padding),
        child: child,
      ),
    ),
  );
}

class Panel extends StatelessWidget {
  const Panel({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    super.key,
  });
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: surface,
      border: Border.all(color: line),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Padding(padding: padding, child: child),
  );
}

class HeroBlock extends StatelessWidget {
  const HeroBlock({
    required this.compact,
    required this.onWork,
    required this.onContact,
    super.key,
  });
  final bool compact;
  final VoidCallback onWork, onContact;

  @override
  Widget build(BuildContext context) {
    final small = MediaQuery.sizeOf(context).width < 400;
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('MOBILE ENGINEER  /  FLUTTER + SWIFT', style: mono(mint, 12)),
        const SizedBox(height: 17),
        Semantics(
          header: true,
          child: Text(
            'Sarthak Patel',
            style: TextStyle(
              color: ink,
              fontSize: compact ? (small ? 49 : 62) : 79,
              fontWeight: FontWeight.w800,
              height: 1.02,
              letterSpacing: -2.6,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'I build mobile apps that work beyond the happy path.',
          style: TextStyle(
            color: mint,
            fontSize: 23,
            fontWeight: FontWeight.w600,
            height: 1.26,
          ),
        ),
        const SizedBox(height: 13),
        const Text(
          '7+ years in mobile engineering. I build with Flutter and native iOS, with a focus on responsive interfaces, offline access, and shipping reliably.',
          style: TextStyle(fontSize: 16, color: muted, height: 1.6),
        ),
        const SizedBox(height: 25),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: onWork,
              icon: const Icon(Icons.south_rounded),
              label: const Text('Explore projects'),
            ),
            OutlinedButton(
              onPressed: onContact,
              child: const Text('Get in touch'),
            ),
          ],
        ),
      ],
    );
    const signal = BuildCard();
    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [details, const SizedBox(height: 30), signal],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 6, child: details),
        const SizedBox(width: 36),
        const Expanded(flex: 4, child: signal),
      ],
    );
  }
}

class BuildCard extends StatelessWidget {
  const BuildCard({super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      border: Border.all(color: line),
      borderRadius: BorderRadius.circular(22),
      gradient: const LinearGradient(
        colors: [Color(0xff1b392f), surface],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.circle, color: mint, size: 9),
              const SizedBox(width: 9),
              Expanded(
                child: Text('PORTFOLIO / SYSTEM NOTES', style: mono(mint, 11)),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1),
          ),
          const _BuildLine(
            '01',
            'Responsive UI',
            'Shared Flutter widgets adapt to screen width.',
          ),
          const SizedBox(height: 13),
          const _BuildLine(
            '02',
            'Project explorer',
            'Filter work by Flutter or native iOS.',
          ),
          const SizedBox(height: 13),
          const _BuildLine(
            '03',
            'Static deployment',
            'Compiled Flutter output, hosted on GitHub Pages.',
          ),
        ],
      ),
    ),
  );
}

class _BuildLine extends StatelessWidget {
  const _BuildLine(this.num, this.title, this.detail);
  final String num, title, detail;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Text(num, style: mono(mint, 12)),
      ),
      const SizedBox(width: 13),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: ink,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            Text(
              detail,
              style: const TextStyle(color: muted, fontSize: 13, height: 1.4),
            ),
          ],
        ),
      ),
    ],
  );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    required this.index,
    required this.title,
    required this.detail,
    super.key,
  });
  final String index, title, detail;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(index, style: mono(mint, 12)),
      const SizedBox(height: 8),
      Semantics(
        header: true,
        child: Text(
          title,
          style: const TextStyle(
            color: ink,
            fontWeight: FontWeight.w800,
            fontSize: 38,
            height: 1.1,
          ),
        ),
      ),
      const SizedBox(height: 10),
      Text(
        detail,
        style: const TextStyle(color: muted, height: 1.45, fontSize: 16),
      ),
    ],
  );
}

class Tags extends StatelessWidget {
  const Tags({required this.tags, super.key});
  final List<String> tags;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 7,
    runSpacing: 7,
    children: [
      for (final tag in tags)
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: line),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            child: Text(
              tag,
              style: const TextStyle(color: muted, fontSize: 12),
            ),
          ),
        ),
    ],
  );
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({required this.project, required this.onOpen, super.key});
  final Project project;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) => Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(project.category, style: mono(mint, 11)),
        const SizedBox(height: 10),
        Text(
          project.name,
          style: const TextStyle(
            color: ink,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 9),
        Text(
          project.description,
          style: const TextStyle(color: muted, height: 1.45, fontSize: 14),
        ),
        const SizedBox(height: 14),
        Tags(tags: project.tags),
        const SizedBox(height: 7),
        TextButton.icon(
          onPressed: onOpen,
          icon: const Icon(Icons.arrow_outward_rounded, size: 16),
          label: Text(
            'Project details',
            semanticsLabel: 'Project details for ${project.name}',
          ),
        ),
      ],
    ),
  );
}

typedef CareerEntry = ({
  String dates,
  String role,
  String company,
  String detail,
});

class CareerRow extends StatelessWidget {
  const CareerRow({required this.compact, required this.item, super.key});
  final bool compact;
  final CareerEntry item;

  @override
  Widget build(BuildContext context) {
    final dates = Text(item.dates, style: mono(mint, 12));
    final role = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.role,
          style: const TextStyle(
            color: ink,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          item.company,
          style: const TextStyle(color: mint, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Text(item.detail, style: const TextStyle(color: muted, height: 1.45)),
      ],
    );
    return Panel(
      child: compact
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [dates, const SizedBox(height: 8), role],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 200, child: dates),
                Expanded(child: role),
              ],
            ),
    );
  }
}
