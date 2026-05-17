import 'package:flutter/material.dart';

class CustomColumnHelper extends StatelessWidget {
  String image;
  String title;
  String subTitle;
  CustomColumnHelper({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        Image(image: AssetImage(image), height: 120, width: 120),
        Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          subTitle,
          style: TextStyle(fontSize: 15, color: Colors.grey, fontWeight: .w300),
        ),
      ],
    );
  }
}
