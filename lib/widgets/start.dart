import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class StartSocialMedia extends StatelessWidget {
  String socialMedia;
  String socialMediaLink;
  StartSocialMedia({
    super.key,
    required this.socialMedia,
    required this.socialMediaLink,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 3, 7, 30),

      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            launchUrl(
              Uri.parse(socialMediaLink),
              mode: LaunchMode.externalApplication,
            );
          },
          child: Text("start social media"),
        ),
      ),
    );
  }
}

