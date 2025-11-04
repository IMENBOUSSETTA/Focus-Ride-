import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';

class Order extends StatefulWidget {
  @override
  _OrderState createState() => _OrderState();
}

class _OrderState extends State<Order> {
  String result = "En attente de détection...";
  final player = AudioPlayer();

  // Fonction principale de détection
  Future<void> detectFatigue() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      print("📸 Image capturée : ${pickedFile.path}");

      var request = http.MultipartRequest(
          'POST', Uri.parse('http://192.168.1.15:5000/predict'));

      request.files.add(await http.MultipartFile.fromPath('image', pickedFile.path));
      request.fields['userId'] = "flutter_user";

      var response = await request.send();
      print("📡 Réponse status code : ${response.statusCode}");

      var responseData = await response.stream.bytesToString();
      print("📥 Données reçues : $responseData");

      var jsonResponse = jsonDecode(responseData);

      setState(() {
        result = jsonResponse["prediction"];
      });

      if (result == "FATIGUE DETECTED" ||
          result == "TELEPHONE DETECTED" ||
          result == "BAILLEMENT DETECTED") {
        player.play(AssetSource('sounds/music.wav'));
      }
    } else {
      print("❗️ Aucun fichier capturé");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Détection de Fatigue")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              result,
              style: TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                detectFatigue();
              },
              child: Text("Prendre une photo"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                textStyle: TextStyle(fontSize: 18),
              ),
            )
          ],
        ),
      ),
    );
  }
}
