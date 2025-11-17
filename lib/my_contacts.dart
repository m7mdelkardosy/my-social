import 'package:flutter/material.dart';
import 'package:proj1/widgets/social.dart';
import 'package:url_launcher/url_launcher.dart';

class MyContacts extends StatelessWidget {
  MyContacts({super.key});

  Map<String, String> socailMedia = {
    'facebook.png': 'https://www.facebook.com/share/17Yyqsij5o/',
    'insta.png':
        'https://www.instagram.com/geemy_alkardosy?igsh=MXI5eHk4djdzM2s3Nw==',
    'snap.png':
        'https://www.snapchat.com/add/th.jmz?share_id=YM8ov0Ri2bM&locale=en-US',
    'messanger.png': 'https://m.me/mohamedgamal.alkardosy',
    'whatsapp.png': 'https://wa.me/+201021421821',
    'whatsapp_b.png': 'https://wa.me/+201554224934',
  };
  @override
  Widget build(BuildContext mycontext) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 3, 7, 30),
        // appBar: AppBar(backgroundColor: Colors.teal),
        body: SizedBox(
          width: double.infinity,

          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(padding: EdgeInsetsGeometry.only(top: 25)),
                CircleAvatar(
                  backgroundImage: AssetImage(
                    'assets/photo_2025-11-09_01-22-27.jpg',
                  ),

                  radius: 100,
                ),

                Padding(padding: EdgeInsetsGeometry.only(top: 10)),
                Text(
                  "Mohamed Gamal ",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "+201021421821",
                      style: TextStyle(fontSize: 22, color: Colors.grey),
                    ),
                    IconButton(
                      icon: Icon(Icons.phone, size: 22, color: Colors.grey),
                      onPressed: () {
                        launchUrl(Uri.parse('tel:+201021421821'));
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20),
                GridView.builder(
                  itemCount: socailMedia.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  itemBuilder: (mycontext, index) {
                    return SocialMediaIcon(
                      socialMedia: socailMedia.keys.toList()[index],
                      socialMediaLink: socailMedia.values.toList()[index],
                    );
                  },
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.only(top: 35, left: 20, right: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
