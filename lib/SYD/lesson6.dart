import 'package:flutter/material.dart';

class HaliimoCV extends StatelessWidget {
  const HaliimoCV({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [

          Container(
            width: 160,
            color: const Color(0xFF2D3E50),

            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const Center(
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage('image/girls.jpg'),
                  ),
                ),
                const SizedBox(height: 50),
                _sidebarHeader("CONTACT"),
                _sidebarInfo(Icons.phone, "+252 61938737"),
                _sidebarInfo(Icons.email, "Haliimo.nur@email.so"),
                _sidebarInfo(Icons.location_on, "Mogadishu, Somalia"),
                _sidebarInfo(Icons.link, "linkedin.com/in/haliimo"),
                const SizedBox(height: 30),
                _sidebarHeader("SKILLS"),
                _sidebarSkill("Flutter & Dart"),
                _sidebarSkill("Mobile App Design"),
                _sidebarSkill("Firebase Backend"),
                _sidebarSkill("Problem Solving"),
              ],
            ),
          ),

          // DHINACA MIDIG (Scroll-ka leh si looga fogaado overflow)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Haliimo Nur Ibrahim",
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    " Software Developer",
                    style: TextStyle(fontSize: 18, color: Colors.blueGrey, letterSpacing: 1.1),
                  ),
                  const SizedBox(height: 20),
                  const Divider(thickness: 2),

                  _sectionTitle("PROFESSIONAL SUMMARY"),
                  const Text(
                    "Dedicated and detail-oriented Software Developer with a strong foundation in mobile application development. Experienced in building user-friendly interfaces with Flutter.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),

                  const SizedBox(height: 25),
                  _sectionTitle("WORK EXPERIENCE"),
                  _experienceEntry(
                      "Mobile App Developer",
                      "2023 - Present",
                      "TechSolution Somalia",
                      "Developed and maintained cross-platform mobile applications for local businesses using Flutter."
                  ),
                  _experienceEntry(
                      "IT Intern",
                      "2022 - 2023",
                      "Global Bank Somalia",
                      "Assisted the IT team in troubleshooting software issues and updating internal databases."
                  ),

                  const SizedBox(height: 25),
                  _sectionTitle("EDUCATION"),
                  _experienceEntry(
                      "BSc in Computer Applications",
                      "2018 - 2022",
                      "Mogadishu University",
                      "Focused on Software Engineering, Data Structures, and Mobile Computing."
                  ),

                  const SizedBox(height: 25),
                  _sectionTitle("PROJECTS"),
                  const Text("• Somali News App: A real-time news aggregator built with Flutter and Firebase."),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- HELPERS ---

  Widget _sidebarHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  Widget _sidebarInfo(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent, size: 14),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 10))),
        ],
      ),
    );
  }

  Widget _sidebarSkill(String skill) {
    return Text("• $skill", style: const TextStyle(color: Colors.white, fontSize: 11, height: 1.8));
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 10),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3E50))),
    );
  }

  Widget _experienceEntry(String role, String date, String company, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // XALKA: Expanded wuxuu qasbaa qoraalka inuu ku ekaado inta u bannaan
              Expanded(
                child: Text(role, style: const TextStyle(fontWeight: FontWeight.bold), overflow: TextOverflow.clip),
              ),
              const SizedBox(width: 10),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          Text(company, style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.blueGrey)),
          Text(desc, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}