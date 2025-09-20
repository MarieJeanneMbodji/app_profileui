import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  //les propriétés de la classe pour la rendre réutilisable
  final String backgroundImagePath;
  final String profileImagePath;
  final double height;

  //Constructeur
  const HeaderWidget({
    super.key,
    this.backgroundImagePath = "",
    this.profileImagePath = "",
    this.height = 400,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          height: height,
          decoration: BoxDecoration(
            color: Colors.black,
            image: DecorationImage(
              image: AssetImage(backgroundImagePath),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.9),
                BlendMode.dstATop,
              ),
            ),
          ),
        ),
        Positioned(
          top: 40,
          left: 10,
          child: IconButton(
            onPressed: () {},
            icon: Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),

        Positioned(
          top: 40,
          right: 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(Icons.notifications_active, color: Colors.green.shade100),
              Icon(
                Icons.favorite,
                color: const Color.fromARGB(255, 231, 100, 143),
              ),
            ],
          ),
        ),

        //titre et sous titre du profil
        Positioned(
          top: height / 3,
          child: Column(
            children: [
              Text(
                "Alioune Badara Diagne",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),

              Text(
                "(dit:Golbert Diagne)",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          //moitié rayon sera dehors et l'autre moitié dedans
          top: height - 70,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 70,
            child: CircleAvatar(
              //rayon du cercle avatar intérieur plus petit pour simuler la bordure
              radius: 63, //rayon du cercle avatar à fond blanc
              backgroundImage: AssetImage(profileImagePath),
            ),
          ),
        ),
      ],
    );
  }
}
