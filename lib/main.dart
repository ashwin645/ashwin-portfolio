import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ashwin Portfolio',
      theme: ThemeData.dark(),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final aboutKey = GlobalKey();
  final skillsKey = GlobalKey();
  final projectsKey = GlobalKey();
  final contactKey = GlobalKey();

  void scrollTo(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        title: const Text(
          "Ashwin B",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => scrollTo(aboutKey),
            child: const Text("About",
                style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => scrollTo(skillsKey),
            child: const Text("Skills",
                style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => scrollTo(projectsKey),
            child: const Text("Projects",
                style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => scrollTo(contactKey),
            child: const Text("Contact",
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // HERO SECTION
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(40),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF0F172A),
                    Color(0xFF1E293B),
                    Color(0xFF38BDF8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [

                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                    ),
                    child: const CircleAvatar(
                      radius: 70,
                      backgroundImage: AssetImage("assets/img.jpeg"),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Hi, I'm Ashwin B",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Flutter Developer • MERN Stack Developer • AI Enthusiast",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () => scrollTo(projectsKey),
                    child: const Text("View Projects"),
                  ),
                ],
              ),
            ),

            // ABOUT
            Container(
              key: aboutKey,
              padding: const EdgeInsets.all(30),
              child: Column(
                children: const [
                  Text(
                    "About Me",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.cyan,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "I am Ashwin B, a B.Sc Information Technology student at KPR College of Arts Science and Research. I am passionate about Flutter, MERN Stack, Artificial Intelligence, and building real-world applications.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            // SKILLS
            Container(
              key: skillsKey,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    "Skills",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.cyan,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: const [
                      SkillCard("Flutter"),
                      SkillCard("Dart"),
                      SkillCard("Java"),
                      SkillCard("C"),
                      SkillCard("C++"),
                      SkillCard("HTML"),
                      SkillCard("CSS"),
                      SkillCard("JavaScript"),
                      SkillCard("AI"),
                    ],
                  ),
                ],
              ),
            ),

            // PROJECTS
            Container(
              key: projectsKey,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [

                  const Text(
                    "Projects",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.cyan,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  projectCard(
                    "Daily Expense and Analytics Dashboard",
                    "A Flutter app for tracking daily expenses with analytics and reports.",

                  ),

                  projectCard(
                    "FixMate",
                    "A Flutter and Firebase based home service booking application connecting customers with service providers.",

                  ),
                ],
              ),
            ),

            // CONTACT
            Container(
              key: contactKey,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: const [

                  Text(
                    "Contact",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.cyan,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  ListTile(
                    leading: Icon(Icons.phone, color: Colors.cyan),
                    title: Text("9600485059"),
                  ),

                  ListTile(
                    leading: Icon(Icons.email, color: Colors.cyan),
                    title: Text(
                      "ashwin45000160@gmail.com",
                    ),
                  ),

                  ListTile(
                    leading: Icon(Icons.location_on,
                        color: Colors.cyan),
                    title: Text("Coimbatore, Tamil Nadu"),
                  ),
                ],
              ),
            ),

            // FOOTER
            Container(
              width: double.infinity,
              color: const Color(0xFF020617),
              padding: const EdgeInsets.all(25),
              child: const Column(
                children: [

                  Text(
                    "Connect With Me",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text("GitHub: ashwin645"),
                  SizedBox(height: 5),

                  Text("LinkedIn: Ashwin B"),
                  SizedBox(height: 5),

                  Text(
                    "Email: ashwin.26j24@kprcas.ac.in",
                  ),

                  SizedBox(height: 15),

                  Text(
                    "©️ 2026 Ashwin B",
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget projectCard(String title, String description) {
    return Card(
      color: const Color(0xFF1E293B),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          description,
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}

class SkillCard extends StatelessWidget {
  final String skill;

  const SkillCard(this.skill, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Text(
          skill,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}