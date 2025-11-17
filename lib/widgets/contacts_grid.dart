
import 'package:flutter/material.dart';
import 'package:proj1/widgets/social.dart';

class ContactsGrid extends StatelessWidget {
  const ContactsGrid({
    super.key,
    required this.socailMedia,
  });

  final Map<String, String> socailMedia;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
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
    );
  }
}