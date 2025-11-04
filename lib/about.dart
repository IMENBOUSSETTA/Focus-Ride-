import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';


class About extends StatefulWidget {
  @override
  _AboutState createState() => _AboutState();
}

class _AboutState extends State<About> {
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      _videoPlayerController = VideoPlayerController.asset('assets/videos/vid.mp4');
      await _videoPlayerController.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: true,
        aspectRatio: 16/9,
        placeholder: Container(color: Colors.grey[300]),
      );
      setState(() {
        _isVideoInitialized = true;
      });
    } catch (e) {
      print("Error initializing video: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo Section - Made larger
            Center(
              child: Column(
                children: [
                  Container(
                    height: 400,  // Increased from 120
                    width: 400,   // Increased from 120
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/logo.png'),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'DRIVER FATIGUE DETECTION',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.lightBlueAccent[700],
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            // Video Section
            Container(
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _isVideoInitialized
                    ? Chewie(controller: _chewieController)
                    : Container(
                        color: Colors.grey[200],
                        child: Center(child: CircularProgressIndicator()),
                      ),
              ),
            ),
            SizedBox(height: 30),
            // Restored Key Features Section
            Text(
              'KEY FEATURES',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.lightBlueAccent[700],
                letterSpacing: 1.1,
              ),
            ),
            SizedBox(height: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFeatureItem('Real-time fatigue detection through eye tracking', Icons.remove_red_eye),
                _buildFeatureItem('Immediate audio and visual alerts', Icons.notifications),
                _buildFeatureItem('Fatigue level history tracking', Icons.history),
                _buildFeatureItem('Data privacy protection', Icons.security),
                _buildFeatureItem('Mobile app and Raspberry Pi integration', Icons.phone_android),
              ],
            ),
            SizedBox(height: 30),
            // Restored Technical Info Section
            Text(
              'TECHNICAL INFORMATION',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.lightBlueAccent[700],
                letterSpacing: 1.1,
              ),
            ),
            SizedBox(height: 15),
            Text(
              'This application uses AI-based fatigue detection algorithms to monitor the driver''s alertness in real-time. '
              'It analyzes eye blinks, yawns, and head movements through the smartphone camera or a fixed vehicle '
              'camera. If signs of drowsiness are detected, the app triggers both visual and audio alerts to ensure the '
              'driver takes a break, enhancing road safety.',

              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 30),
            // Restored Footer
            Center(
              child: Column(
                children: [
                  Text(
                    'ÉCOLE NATIONALE DES SCIENCES DE L\'INFORMATIQUE',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.lightBlueAccent[700],
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    '2024-2025 | ENGINEERING INNOVATION',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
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

  Widget _buildFeatureItem(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.lightBlueAccent.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20, color: Colors.lightBlueAccent[700]),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
