import 'package:flutter/material.dart';

// Color Constants
const Color PRIMARY_COLOR = Color(0xFF00C9A7);
const Color DARK_BG = Color(0xFF0D1117);
const Color WHITE_COLOR = Colors.white;
const Color CARD_BG = Color(0xFF161B22);
const Color TEXT_SECONDARY = Color(0xFF8B949E);

// Portfolio Constants
const String FULL_NAME = "Muhammad Abdullah";
const String TAGLINE =
    "UI/UX Designer | Full Stack Developer | WordPress Expert | Game Developer";
const String ABOUT_TEXT =
    "I'm a passionate developer who loves turning creative ideas into functional, beautiful, and user-friendly digital experiences. With over 2 years of hands-on experience, I specialize in designing and building responsive, high-performance websites, games, and applications that bring concepts to life.";
const String DRIVES_TEXT =
    "I'm driven by problem-solving, creativity, and continuous learning. Whether it's designing a sleek UI, optimizing a game engine, or experimenting with new frameworks — I'm all in.";
const String LEARNING_TEXT =
    "Exploring advanced React, Next.js, backend APIs with Nest.js, and diving deeper into game physics and animation with GSAP & Unreal Engine.";
const String QUOTE = "I don't just build websites — I build experiences.";

final List<Map<String, String>> SKILLS = [
  {"name": "UI/UX Design", "icon": "🎨"},
  {"name": "Front-End Development", "icon": "💻"},
  {"name": "Back-End Development", "icon": "⚙️"},
  {"name": "Game Development", "icon": "🧠"},
  {"name": "WordPress Development", "icon": "🌐"},
];

final List<String> TECH_STACK = [
  "HTML",
  "CSS",
  "JavaScript",
  "React",
  "Next.js",
  "Redux Toolkit",
  "GSAP",
  "Tailwind CSS",
  "Node.js",
  "Nest.js",
  "PHP",
  "Django",
  "MongoDB",
  "MySQL",
  "Unity",
  "Unreal Engine",
];

final List<Map<String, String>> PROJECTS = [
  {
    "name": "Portfolio Website",
    "description":
        "A modern, responsive portfolio showcasing design and development skills.",
    "link": "https://portfolio.example.com",
  },
  {
    "name": "Amazon Clone",
    "description":
        "Full-stack e-commerce platform with payment integration and admin dashboard.",
    "link": "https://amazon-clone.example.com",
  },
  {
    "name": "Dad Joke Generator",
    "description":
        "Interactive web app that fetches and displays random dad jokes with animations.",
    "link": "https://dad-jokes.example.com",
  },
  {
    "name": "Tower Defense Game",
    "description":
        "Strategic tower defense game built with Unity featuring multiple levels and power-ups.",
    "link": "https://tower-defense.example.com",
  },
];

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Muhammad Abdullah',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: DARK_BG,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: WHITE_COLOR,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            color: WHITE_COLOR,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(color: TEXT_SECONDARY, fontSize: 16),
        ),
      ),
      home: const PortfolioScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({Key? key}) : super(key: key);

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            SplashScreen(),
            AboutSection(),
            SkillsSection(),
            DrivesSection(),
            TechStackSection(),
            LearningSection(),
            ProjectsSection(),
            QuoteSection(),
            SocialSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _scrollToTop,
        backgroundColor: PRIMARY_COLOR,
        child: const Icon(Icons.arrow_upward, color: DARK_BG),
      ),
      bottomNavigationBar: BottomNavBar(
        onTabChanged: (index) {
          setState(() => _currentPage = index);
        },
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _displayedText = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..forward();

    Future.delayed(const Duration(milliseconds: 100), () {
      _typeText();
    });
  }

  void _typeText() {
    if (!mounted) return;
    if (_displayedText < TAGLINE.length) {
      setState(() => _displayedText++);
      Future.delayed(const Duration(milliseconds: 30), _typeText);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [DARK_BG, CARD_BG],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ScaleTransition(
            scale: Tween<double>(begin: 0.5, end: 1.0).animate(
              CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
            ),
            child: Text(
              "Hey there! 👋",
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontSize: 40),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Text(
                  "I'm $FULL_NAME\n${TAGLINE.substring(0, _displayedText)}${_displayedText < TAGLINE.length ? '|' : ''}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: PRIMARY_COLOR,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.6,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("About Me", style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          AnimatedCard(
            child: Text(
              ABOUT_TEXT,
              style: const TextStyle(
                color: TEXT_SECONDARY,
                fontSize: 16,
                height: 1.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("What I Do", style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          ...List.generate(
            SKILLS.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SkillTile(skill: SKILLS[index], delay: index * 100),
            ),
          ),
        ],
      ),
    );
  }
}

class SkillTile extends StatefulWidget {
  final Map<String, String> skill;
  final int delay;

  const SkillTile({Key? key, required this.skill, required this.delay})
    : super(key: key);

  @override
  State<SkillTile> createState() => _SkillTileState();
}

class _SkillTileState extends State<SkillTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(-0.5, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CARD_BG,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: PRIMARY_COLOR.withOpacity(0.2), width: 1),
        ),
        child: Row(
          children: [
            Text(widget.skill["icon"]!, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                widget.skill["name"]!,
                style: const TextStyle(
                  color: WHITE_COLOR,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: PRIMARY_COLOR,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DrivesSection extends StatelessWidget {
  const DrivesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "What Drives Me",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          AnimatedCard(
            child: Text(
              DRIVES_TEXT,
              style: const TextStyle(
                color: TEXT_SECONDARY,
                fontSize: 16,
                height: 1.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TechStackSection extends StatelessWidget {
  const TechStackSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Tech Toolbox",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: List.generate(
              TECH_STACK.length,
              (index) => TechBadge(tech: TECH_STACK[index], delay: index * 50),
            ),
          ),
        ],
      ),
    );
  }
}

class TechBadge extends StatefulWidget {
  final String tech;
  final int delay;

  const TechBadge({Key? key, required this.tech, required this.delay})
    : super(key: key);

  @override
  State<TechBadge> createState() => _TechBadgeState();
}

class _TechBadgeState extends State<TechBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(
        begin: 0,
        end: 1,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut)),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: _isHovered ? PRIMARY_COLOR : CARD_BG,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: PRIMARY_COLOR.withOpacity(_isHovered ? 1 : 0.3),
              width: 1,
            ),
          ),
          child: Text(
            widget.tech,
            style: TextStyle(
              color: _isHovered ? DARK_BG : PRIMARY_COLOR,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class LearningSection extends StatelessWidget {
  const LearningSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Currently Learning",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          AnimatedCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("📚", style: TextStyle(fontSize: 24)),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    LEARNING_TEXT,
                    style: const TextStyle(
                      color: TEXT_SECONDARY,
                      fontSize: 16,
                      height: 1.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Featured Projects",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          ...List.generate(
            PROJECTS.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ProjectCard(project: PROJECTS[index], delay: index * 100),
            ),
          ),
        ],
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  final Map<String, String> project;
  final int delay;

  const ProjectCard({Key? key, required this.project, required this.delay})
    : super(key: key);

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
      child: FadeTransition(
        opacity: _controller,
        child: MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Project: ${widget.project["name"]}"),
                  backgroundColor: PRIMARY_COLOR,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _isHovered ? CARD_BG.withOpacity(0.8) : CARD_BG,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _isHovered
                      ? PRIMARY_COLOR
                      : PRIMARY_COLOR.withOpacity(0.2),
                  width: 2,
                ),
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: PRIMARY_COLOR.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 0,
                        ),
                      ]
                    : [],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.project["name"]!,
                        style: const TextStyle(
                          color: WHITE_COLOR,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(Icons.arrow_outward, color: PRIMARY_COLOR, size: 20),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.project["description"]!,
                    style: const TextStyle(
                      color: TEXT_SECONDARY,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class QuoteSection extends StatefulWidget {
  const QuoteSection({Key? key}) : super(key: key);

  @override
  State<QuoteSection> createState() => _QuoteSectionState();
}

class _QuoteSectionState extends State<QuoteSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: FadeTransition(
        opacity: _controller,
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                PRIMARY_COLOR.withOpacity(0.1),
                PRIMARY_COLOR.withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: PRIMARY_COLOR.withOpacity(0.3), width: 2),
          ),
          child: Text(
            QUOTE,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: PRIMARY_COLOR,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.8,
            ),
          ),
        ),
      ),
    );
  }
}

class SocialSection extends StatelessWidget {
  const SocialSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Let's Connect",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SocialButton(
                icon: Icons.mail_outline,
                label: "Email",
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "📧 Email: muhammadabdullah13112004@gmail.com",
                      ),
                      backgroundColor: PRIMARY_COLOR,
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
              const SizedBox(width: 12),
              SocialButton(
                icon: Icons.link,
                label: "LinkedIn",
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "🔗 LinkedIn: linkedin.com/in/muhammadabdullah13112004",
                      ),
                      backgroundColor: PRIMARY_COLOR,
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SocialButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const SocialButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.onTap,
  }) : super(key: key);

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: _isHovered ? PRIMARY_COLOR : CARD_BG,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: PRIMARY_COLOR, width: 2),
          ),
          child: Row(
            children: [
              Icon(
                widget.icon,
                color: _isHovered ? DARK_BG : PRIMARY_COLOR,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: TextStyle(
                  color: _isHovered ? DARK_BG : PRIMARY_COLOR,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomNavBar extends StatefulWidget {
  final Function(int) onTabChanged;

  const BottomNavBar({Key? key, required this.onTabChanged}) : super(key: key);

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: PRIMARY_COLOR.withOpacity(0.2))),
        color: CARD_BG,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem("About", 0),
              _buildNavItem("Skills", 1),
              _buildNavItem("Projects", 2),
              _buildNavItem("Contact", 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedIndex = index);
        widget.onTabChanged(index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? PRIMARY_COLOR.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? PRIMARY_COLOR : Colors.transparent,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? PRIMARY_COLOR : TEXT_SECONDARY,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class AnimatedCard extends StatefulWidget {
  final Widget child;

  const AnimatedCard({Key? key, required this.child}) : super(key: key);

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.2),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: CARD_BG,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: PRIMARY_COLOR.withOpacity(0.2), width: 1),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
