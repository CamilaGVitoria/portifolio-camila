import 'package:flutter/material.dart';
import '../core/app_breakpoints.dart';
import '../core/url_helper.dart';
import '../widgets/section_underline.dart';

enum _ProjectCategory {
  all,
  landingPages,
  fullSites,
  others;

  String label(bool isEnglish) {
    switch (this) {
      case _ProjectCategory.all:
        return isEnglish ? 'All' : 'Todos';
      case _ProjectCategory.landingPages:
        return 'Landing Pages';
      case _ProjectCategory.fullSites:
        return isEnglish ? 'Full Websites' : 'Sites Completos';
      case _ProjectCategory.others:
        return isEnglish ? 'Others' : 'Outros';
    }
  }
}

class _ProjectItem {
  final String id;
  final _ProjectCategory category;
  final String title;
  final String description;
  final String linkText;
  final String url;
  final IconData icon;
  final bool isInProgress;
  final List<MapEntry<String, String>>? links;
  final String? previewImage;

  const _ProjectItem({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    this.linkText = '',
    this.url = '',
    required this.icon,
    this.isInProgress = false,
    this.links,
    this.previewImage,
  });
}

class ProjectsSection extends StatefulWidget {
  final bool isEnglish;

  const ProjectsSection({super.key, required this.isEnglish});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  _ProjectCategory _selectedCategory = _ProjectCategory.all;

  List<_ProjectItem> _buildProjects(bool isEnglish) => [
    _ProjectItem(
      id: 'trackflow',
      category: _ProjectCategory.fullSites,
      title: "TrackFlow",
      description: isEnglish
          ? "Clinical telemonitoring platform. Full development of the front-end interface, focusing on usability and a fluid user experience."
          : "Plataforma de telemonitoramento clínico. Desenvolvimento completo da interface front-end, focando em usabilidade e experiência fluida para os usuários.",
      linkText: "trackflow.net.br",
      url: "https://trackflow.net.br",
      previewImage: "assets/images/projects/trackflow.jpg",
      icon: Icons.health_and_safety,
    ),
    _ProjectItem(
      id: 'talita',
      category: _ProjectCategory.landingPages,
      title: isEnglish
          ? "Nutritionist Talita Gonçalves"
          : "Nutricionista Talita Gonçalves",
      description: isEnglish
          ? "Professional landing page developed for patient conversion, featuring a modern, responsive, and web-optimized layout."
          : "Landing page profissional desenvolvida para conversão de pacientes, com layout moderno, responsivo e otimizado para a web.",
      linkText: "talitagoncalvesnutri.com.br",
      url: "https://www.talitagoncalvesnutri.com.br",
      previewImage: "assets/images/projects/talita.jpg",
      icon: Icons.restaurant_menu,
    ),
    _ProjectItem(
      id: 'portfolio',
      category: _ProjectCategory.landingPages,
      title: isEnglish ? "Personal Portfolio" : "Portfólio Pessoal",
      description: isEnglish
          ? "This very website! Developed 100% in Flutter Web applying Clean Code concepts, responsiveness, and componentization."
          : "Este próprio site! Desenvolvido 100% em Flutter Web aplicando conceitos de Clean Code, responsividade e componentização.",
      linkText: isEnglish ? "View on GitHub" : "Ver no GitHub",
      url: "https://github.com/CamilaGVitoria/portifolio-camila",
      icon: Icons.code,
    ),
    _ProjectItem(
      id: 'mobile_experiments',
      category: _ProjectCategory.others,
      title: isEnglish ? "Mobile Experiments" : "Experimentos Mobile",
      description: isEnglish
          ? "Collection of mobile applications developed in Flutter focusing on building advanced layouts, componentization, and front-end data consumption."
          : "Coleção de aplicativos mobile desenvolvidos em Flutter focando na construção de layouts avançados, componentização e consumo de dados no front-end.",
      linkText: isEnglish ? "View repository" : "Ver repositório",
      url: "https://github.com/CamilaGVitoria/apps",
      icon: Icons.app_shortcut_rounded,
    ),
    _ProjectItem(
      id: 'mcu_collector',
      category: _ProjectCategory.fullSites,
      title: "MCU Collector",
      description: isEnglish
          ? "Web and mobile app that turns the passion for Marvel into an interactive sticker album. Track, organize, and complete a digital collection of MCU characters."
          : "Aplicação web e mobile que transforma a paixão pela Marvel em um álbum de figurinhas interativo. Rastreie, organize e complete sua coleção digital de personagens do MCU.",
      icon: Icons.stars_outlined,
      previewImage: "assets/images/projects/mcu_collector.jpg",
      links: [
        MapEntry("GitHub", "https://github.com/CamilaGVitoria/mcu_collector"),
        MapEntry(
          isEnglish ? "Website" : "Site Web",
          "https://mcu-collector.netlify.app",
        ),
        MapEntry(
          "Download APK",
          "https://github.com/CamilaGVitoria/mcu_collector/releases/tag/v1.0.0",
        ),
      ],
    ),
    _ProjectItem(
      id: 'desafio_frontend',
      category: _ProjectCategory.landingPages,
      title: isEnglish
          ? "Landing Page — Front-end Challenge"
          : "Landing Page — Desafio Front-end",
      description: isEnglish
          ? "Project developed as a Front-end technical challenge, using fictional data and visual identity for study and portfolio purposes."
          : "Projeto desenvolvido como desafio técnico de Front-end, utilizando dados e identidade visual fictícios para fins de estudo e portfólio.",
      linkText: isEnglish ? "View Website" : "Acessar site",
      url: "https://desafio-frontend-camila-goncalves.netlify.app",
      icon: Icons.web_rounded,
      previewImage: "assets/images/projects/desafio_frontend.jpg",
    ),
    _ProjectItem(
      id: 'omatematico',
      category: _ProjectCategory.fullSites,
      title: "O Matemático",
      description: isEnglish
          ? "Educational math platform featuring real SAEGO and ENEM practice exams, logic games, and rankings to track student progress."
          : "Plataforma educacional de matemática com simulados reais do SAEGO e do ENEM, jogos de raciocínio e rankings para acompanhar a evolução dos estudantes.",
      linkText: "omatematico.net.br",
      url: "https://www.omatematico.net.br",
      icon: Icons.calculate_rounded,
      previewImage: "assets/images/projects/omatematico.jpg",
    ),
    _ProjectItem(
      id: 'new_solutions',
      category: _ProjectCategory.others,
      title: isEnglish ? "New Solutions" : "Novas Soluções",
      description: isEnglish
          ? "Modern interfaces and responsive applications are currently being structured. Development never stops."
          : "Interfaces modernas e aplicações responsivas estão sendo estruturadas neste momento. O desenvolvimento não para.",
      linkText: isEnglish ? "In progress..." : "Em andamento...",
      url: "",
      icon: Icons.hourglass_top_rounded,
      isInProgress: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < AppBreakpoints.medium;
    final allProjects = _buildProjects(widget.isEnglish);
    final filteredProjects = _selectedCategory == _ProjectCategory.all
        ? allProjects
        : allProjects.where((p) => p.category == _selectedCategory).toList();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                widget.isEnglish ? "My Projects" : "Meus Projetos",
                style: TextStyle(
                  fontSize: isMobile ? 28 : 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const SectionUnderline(),
              const SizedBox(height: 32),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: _ProjectCategory.values
                    .map(
                      (category) => _FilterButton(
                        label: category.label(widget.isEnglish),
                        isSelected: _selectedCategory == category,
                        onTap: () =>
                            setState(() => _selectedCategory = category),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  final availableWidth = constraints.maxWidth;
                  const spacing = 24.0;
                  int columns = (availableWidth / 350).floor().clamp(1, 3);
                  final cardWidth =
                      (availableWidth - (spacing * (columns - 1))) / columns;

                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: Wrap(
                      key: ValueKey(_selectedCategory),
                      spacing: spacing,
                      runSpacing: spacing,
                      alignment: WrapAlignment.center,
                      children: filteredProjects
                          .map(
                            (project) => _ProjectCard(
                              key: ValueKey(project.id),
                              cardWidth: cardWidth,
                              isMobile: columns == 1,
                              title: project.title,
                              description: project.description,
                              linkText: project.linkText,
                              url: project.url,
                              icon: project.icon,
                              isInProgress: project.isInProgress,
                              links: project.links,
                              previewImage: project.previewImage,
                            ),
                          )
                          .toList(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterButton extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_FilterButton> createState() => _FilterButtonState();
}

class _FilterButtonState extends State<_FilterButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? colorScheme.primary
                  : _isHovered
                  ? colorScheme.primary.withValues(alpha: 0.12)
                  : colorScheme.surface,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: widget.isSelected
                    ? colorScheme.primary
                    : _isHovered
                    ? colorScheme.primary.withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: Text(
              widget.label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: widget.isSelected
                    ? FontWeight.bold
                    : FontWeight.w500,
                color: widget.isSelected
                    ? Colors.black
                    : Colors.white.withValues(alpha: _isHovered ? 1.0 : 0.75),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final double cardWidth;
  final bool isMobile;
  final String title;
  final String description;
  final String linkText;
  final String url;
  final IconData icon;
  final bool isInProgress;
  final List<MapEntry<String, String>>? links;
  final String? previewImage;

  const _ProjectCard({
    super.key,
    required this.cardWidth,
    required this.isMobile,
    required this.title,
    required this.description,
    this.linkText = '',
    this.url = '',
    required this.icon,
    this.isInProgress = false,
    this.links,
    this.previewImage,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final showHover = _isHovered && !widget.isInProgress;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Opacity(
        opacity: widget.isInProgress ? 0.5 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.isMobile ? double.infinity : widget.cardWidth,
          height: widget.isMobile ? null : 400,
          clipBehavior: Clip.antiAlias,
          transform: showHover
              ? Matrix4.translationValues(0.0, -4.0, 0.0)
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: showHover
                  ? colorScheme.primary.withValues(alpha: 0.3)
                  : widget.isInProgress
                  ? colorScheme.primary.withValues(alpha: 0.2)
                  : Colors.white.withValues(alpha: 0.05),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(colorScheme, showHover),
              _expandIfDesktop(
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.description,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.6),
                          height: 1.5,
                        ),
                      ),
                      if (!widget.isMobile) const Spacer(),
                      if (widget.isMobile) const SizedBox(height: 24),
                      if (widget.links != null)
                        ...widget.links!.map(
                          (link) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Semantics(
                              label: 'Abrir ${link.key}',
                              button: true,
                              child: GestureDetector(
                                onTap: () => launchExternalUrl(link.value),
                                child: MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: Row(
                                    children: [
                                      Icon(
                                        link.key.contains('GitHub')
                                            ? Icons.code
                                            : link.key.contains('Download') ||
                                                  link.key.contains('APK')
                                            ? Icons.download_rounded
                                            : Icons.language,
                                        color: colorScheme.primary,
                                        size: 14,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        link.key,
                                        style: TextStyle(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        color: colorScheme.primary,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        Semantics(
                          label: widget.isInProgress
                              ? widget.linkText
                              : 'Abrir ${widget.title}',
                          button: !widget.isInProgress,
                          child: GestureDetector(
                            onTap: widget.isInProgress
                                ? null
                                : () => launchExternalUrl(widget.url),
                            child: MouseRegion(
                              cursor: widget.isInProgress
                                  ? SystemMouseCursors.basic
                                  : SystemMouseCursors.click,
                              child: Row(
                                children: [
                                  Text(
                                    widget.linkText,
                                    style: TextStyle(
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  if (!widget.isInProgress)
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      color: colorScheme.primary,
                                      size: 16,
                                    ),
                                ],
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
      ),
    );
  }

  Widget _expandIfDesktop(Widget child) =>
      widget.isMobile ? child : Expanded(child: child);

  Widget _buildHeader(ColorScheme colorScheme, bool showHover) {
    return SizedBox(
      height: 150,
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (widget.previewImage != null)
              ClipRect(
                child: AnimatedScale(
                  scale: showHover ? 1.06 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  child: Image.asset(
                    widget.previewImage!,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    filterQuality: FilterQuality.medium,
                    semanticLabel: 'Preview de ${widget.title}',
                  ),
                ),
              )
            else
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colorScheme.primary.withValues(alpha: 0.18),
                      colorScheme.surface,
                    ],
                  ),
                ),
              ),
            // Overlay para garantir legibilidade do ícone e título e evitar fresta de subpixel
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.5, 0.9, 1.0],
                  colors: [
                    Colors.black.withValues(alpha: 0.1),
                    colorScheme.surface.withValues(alpha: 0.72),
                    colorScheme.surface,
                    colorScheme.surface,
                  ],
                ),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(widget.icon, color: colorScheme.primary, size: 32),
                  const SizedBox(height: 10),
                  Text(
                    widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
