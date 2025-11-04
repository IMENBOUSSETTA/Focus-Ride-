import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre stylisé
            const Text(
              "Who’s behind \nthis ?",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 30),

            // Liste des membres
            _buildMember("assets/images/emna_koubaa.jpg", "Emna Koubaa"),
            _buildMember("assets/images/emna_mellouli.jpg", "Emna Mellouli"),
            _buildMember("assets/images/imen_boussetta.jpg", "Imen Boussetta"),
          ],
        ),
      ),
    );
  }

  Widget _buildMember(String imagePath, String name) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          // Image de profil arrondie
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(imagePath),
          ),
          const SizedBox(width: 16),

          // Nom du membre
          Text(
            name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

