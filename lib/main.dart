import 'package:app_profileui/header_widget.dart';
import 'package:app_profileui/social_networks.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Profile UI",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: Profilepage(),
    );
  }
}

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  @override
  Widget build(BuildContext context) {
    //hauteur de l'écran
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        //création d'un objet de la classe HearderWidget
        children: [
          HeaderWidget(
            backgroundImagePath: "assets/Photo-sl.jpg",
            profileImagePath: "assets/golbert-diagne.jpg",
            height: height / 2,
          ),
          const SizedBox(height: 75),
          const SocialMediaWidget(),
          const SizedBox(height: 15),
          buildBibliographie(),
        ],
      ),
    );
  }

  Widget buildBibliographie() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Text(
            "Bibliographie",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              '''Disparu le 3 avril 2020, Golbert Diagne est né en septembre 1941 à Saint-Louis.
              Golbert, fils de Malal Diagne et de Diariatou Fary Laobé Ndoye est élevé chez ses grans-parents
              au quartier de Guet Ndar, à Saint-Louis.''',
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontWeight: FontWeight.w300,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
