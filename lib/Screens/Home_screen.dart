import 'package:flutter/material.dart';
import 'Etudiant_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Ma classe SIL2 - Lovely',
          
          style: TextStyle(color: Colors.lightBlue, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.lightBlue),
            onPressed: () {},
          ),
          GestureDetector(
            onTap: () {},
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.deepPurple,
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: _currentIndex == 0
          ? _buildHomePage()
          : _currentIndex == 1
              ? const EtudiantScreen()
              : Center(child: Text(_currentIndex == 2 ? 'Messages' : 'Planning')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Étudiant'),
          BottomNavigationBarItem(icon: Icon(Icons.message_outlined), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Planning'),
        ],
      ),
    );
  }

  Widget _buildHomePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bonjour
          Text(
            'Bonjour, ${widget.username} !',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Prêt pour vos sessions d\'aujourd\'hui ?',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 20),

          // Prochain cours
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'PROCHAIN COURS',
                      style: TextStyle(fontSize: 11, color: Colors.deepPurple, fontWeight: FontWeight.bold),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 14, color: Colors.deepPurple),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Programmation mobile Flutter',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const Text('Prof. Zoukil ORESTE', style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.calendar_today, size: 13, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('16 Avril 2026', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    SizedBox(width: 12),
                    Icon(Icons.access_time, size: 13, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('16:30 - 18:00', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    SizedBox(width: 12),
                    Icon(Icons.location_on_outlined, size: 13, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('Amphi C', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Étudiants suivis
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  CircleAvatar(radius: 16, backgroundColor: Colors.deepPurple, child: Icon(Icons.people, color: Colors.white, size: 16)),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Étudiants suivis', style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('cette semaine', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ],
              ),
              const Text('24', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),

          // Raccourcis rapides
          const Text('Raccourcis rapides', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          _buildRaccourci(Icons.people_outline, 'Liste des étudiants', 'Gérez vos camarades', () {
            setState(() => _currentIndex = 1);
          }),
          const SizedBox(height: 10),
          _buildRaccourci(Icons.message_outlined, 'Messages', '3 nouvelles notifications', () {
            setState(() => _currentIndex = 2);
          }),
          const SizedBox(height: 10),
          _buildRaccourci(Icons.calendar_today_outlined, 'Planning', 'Voir emploi du temps', () {
            setState(() => _currentIndex = 3);
          }),
          const SizedBox(height: 24),

          // Progression
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      height: 80,
                      width: 80,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: 0.75,
                            strokeWidth: 8,
                            backgroundColor: Colors.grey.shade300,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.deepPurple),
                          ),
                          const Text('75%', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Progression du semestre', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text(
                            'Vous avez complété 12 des 16 modules prévus. Continuez sur cette lancée !',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRaccourci(IconData icon, String titre, String sousTitre, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.deepPurple.shade50,
              child: Icon(icon, color: Colors.deepPurple, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titre, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(sousTitre, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}