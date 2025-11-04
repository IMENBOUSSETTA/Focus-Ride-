import 'package:flutter/material.dart';

class Facts extends StatelessWidget {
  const Facts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Did you know?"),
        centerTitle: true,
      ),
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.7, // 70% de la largeur
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.all(20),
            children: [
              _buildFactBox(
                icon: Icons.warning,
                fact: "Drowsiness is the number one cause of motorway fatalities",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.bedtime,
                fact: "French drivers lose the equivalent of one night's sleep",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.timer,
                fact: "31% of drivers have a sleep deficit of 1 hour when setting off",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.visibility_off,
                fact: "17h awake = same impairment as 0.05% blood alcohol level",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.emoji_people,
                fact: "Young drivers are 4x more likely to crash when tired",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.airline_seat_flat,
                fact: "Microsleeps (4-5 seconds) can happen without warning",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.local_hospital,
                fact: "Tiredness contributes to 20% of all road accidents",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.directions_car,
                fact: "Commercial drivers are at higher risk of fatigue-related accidents",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.lunch_dining,
                fact: "Heavy meals increase fatigue risk by 50% when driving",
              ),
              SizedBox(height: 20),
              _buildFactBox(
                icon: Icons.airline_seat_recline_extra,
                fact: "Poor posture increases fatigue symptoms by 40%",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFactBox({
    required IconData icon,
    required String fact,
  }) {
    return MouseRegion(
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.lightBlueAccent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.lightBlueAccent),
            SizedBox(height: 15),
            Text(
              fact,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade800,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      onEnter: (event) => _updateHoverState(true),
      onExit: (event) => _updateHoverState(false),
    );
  }

  void _updateHoverState(bool isHovered) {
    // L'animation est gérée automatiquement par AnimatedContainer
  }
}