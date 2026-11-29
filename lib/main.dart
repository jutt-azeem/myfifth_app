
import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

const Color purple = Color(0xff7928CA);
const Color blue = Color(0xff3B82F6);
const Color pink = Color(0xffEC4899);

const LinearGradient mainGradient = LinearGradient(
  colors: [purple, blue, pink],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AZEEM Portfolio',
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xffF7F4FF),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xff151126),
      ),

      home: PortfolioHome(
        isDarkMode: isDarkMode,
        onThemeChanged: (value) {
          setState(() {
            isDarkMode = value;
          });
        },
      ),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const PortfolioHome({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  int selectedIndex = 0;

  final List<String> sectionNames = [
    'Home',
    'About',
    'Skills',
    'Projects',
    'Contact',
  ];

  final List<IconData> sectionIcons = [
    Icons.home_rounded,
    Icons.person_rounded,
    Icons.code_rounded,
    Icons.work_rounded,
    Icons.email_rounded,
  ];

  void navigateToSection(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'AZEEM PORTFOLIO',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              widget.onThemeChanged(!widget.isDarkMode);
            },
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            tooltip: 'Change Theme',
          ),
        ],
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.isDarkMode
                ? [
              const Color(0xff151126),
              const Color(0xff24143F),
              const Color(0xff171B39),
            ]
                : [
              const Color(0xffF7F4FF),
              const Color(0xffE9E5FF),
              const Color(0xffFCEAF5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (selectedIndex == 0)
                  ...[
                    buildHomeSection(),
                    buildAboutSection(),
                    buildSkillsSection(),
                    buildProjectsSection(),
                    buildContactSection(),
                  ],

                if (selectedIndex == 1)
                  ...[
                    buildHomeSection(),
                    buildAboutSection(),
                  ],

                if (selectedIndex == 2)
                  buildSkillsSection(),

                if (selectedIndex == 3)
                  buildProjectsSection(),

                if (selectedIndex == 4)
                  buildContactSection(),

                const SizedBox(height: 25),

                Center(
                  child: Text(
                    '© 2026 AZEEM. All Rights Reserved.',
                    style: TextStyle(
                      color: Theme.of(context).hintColor,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: pink,
        foregroundColor: Colors.white,
        onPressed: () {
          navigateToSection(4);
        },
        tooltip: 'Contact Me',
        child: const Icon(Icons.message_rounded),
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: mainGradient,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(22),
          ),
          boxShadow: [
            BoxShadow(
              color: purple.withAlpha(50),
              blurRadius: 15,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(22),
          ),
          child: NavigationBar(
            backgroundColor: Colors.transparent,
            indicatorColor: Colors.white.withAlpha(55),
            selectedIndex: selectedIndex,
            onDestinationSelected: navigateToSection,
            labelBehavior:
            NavigationDestinationLabelBehavior.alwaysShow,
            destinations: List.generate(
              sectionNames.length,
                  (index) => NavigationDestination(
                icon: Icon(
                  sectionIcons[index],
                  color: Colors.white70,
                ),
                selectedIcon: Icon(
                  sectionIcons[index],
                  color: Colors.white,
                ),
                label: sectionNames[index],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // HOME SECTION

  Widget buildHomeSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: mainGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: purple.withAlpha(65),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xffEDE9FE),
              child: Icon(
                Icons.person_rounded,
                size: 65,
                color: purple,
              ),
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'AZEEM',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Flutter Developer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'I create beautiful and user-friendly mobile '
                'applications using Flutter and Dart. '
                'Passionate about modern UI design and technology.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              height: 1.6,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              navigateToSection(3);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: purple,
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 13,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: const Text(
              'View My Projects',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ABOUT SECTION

  Widget buildAboutSection() {
    return sectionContainer(
      title: 'About Me',
      icon: Icons.person_outline_rounded,
      child: const Text(
        'Hello! My name is Azeem. I am a passionate '
            'Flutter Developer interested in creating modern '
            'mobile applications. I enjoy learning new '
            'technologies and improving my development skills. '
            'My goal is to build high-quality applications '
            'with clean design and great user experience.',
        style: TextStyle(
          fontSize: 15,
          height: 1.7,
        ),
      ),
    );
  }

  // SKILLS SECTION

  Widget buildSkillsSection() {
    final skills = [
      ['Flutter', Icons.phone_android_rounded],
      ['Dart', Icons.code_rounded],
      ['Firebase', Icons.local_fire_department_rounded],
      ['UI/UX Design', Icons.design_services_rounded],
    ];

    return sectionContainer(
      title: 'My Skills',
      icon: Icons.computer_rounded,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: skills.length,
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.65,
        ),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  [
                    purple,
                    blue,
                    pink,
                    const Color(0xff8E44AD),
                  ][index],
                  const Color(0xff5E60CE),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  skills[index][1] as IconData,
                  color: Colors.white,
                  size: 32,
                ),
                const SizedBox(height: 10),
                Text(
                  skills[index][0] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // PROJECTS SECTION

  Widget buildProjectsSection() {
    final projects = [
      {
        'title': 'Profile App',
        'description': 'A professional profile screen using Flutter.',
        'icon': Icons.person_rounded,
      },
      {
        'title': 'Registration App',
        'description': 'A user registration interface with validation.',
        'icon': Icons.app_registration_rounded,
      },
      {
        'title': 'Portfolio App',
        'description': 'A personal portfolio application using Flutter.',
        'icon': Icons.work_rounded,
      },
    ];

    return sectionContainer(
      title: 'My Projects',
      icon: Icons.work_outline_rounded,
      child: Column(
        children: projects.asMap().entries.map((entry) {
          final index = entry.key;
          final project = entry.value;

          return Container(
            margin: const EdgeInsets.only(bottom: 13),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: index == 0
                    ? [purple, blue]
                    : index == 1
                    ? [pink, purple]
                    : [blue, pink],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: purple.withAlpha(35),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(45),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  project['icon'] as IconData,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              title: Text(
                project['title'] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 7),
                child: Text(
                  project['description'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // CONTACT SECTION

  Widget buildContactSection() {
    return sectionContainer(
      title: 'Contact Me',
      icon: Icons.contact_mail_rounded,
      child: Column(
        children: [
          contactTile(
            Icons.email_rounded,
            'Email',
            'azeemjut7786@gmail.com',
          ),
          const Divider(),
          contactTile(
            Icons.phone_rounded,
            'Phone',
            'Add Your Phone Number',
          ),
          const Divider(),
          contactTile(
            Icons.location_on_rounded,
            'Location',
            'Pakistan',
          ),
        ],
      ),
    );
  }

  // REUSABLE SECTION

  Widget sectionContainer({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withAlpha(
          widget.isDarkMode ? 210 : 235,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: purple.withAlpha(35),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: purple.withAlpha(18),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  gradient: mainGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }

  // CONTACT TILE

  Widget contactTile(
      IconData icon,
      String title,
      String value,
      ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          gradient: mainGradient,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Icon(
          icon,
          color: Colors.white,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(value),
    );
  }
}
