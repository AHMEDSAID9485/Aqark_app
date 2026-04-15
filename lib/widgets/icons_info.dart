//import 'package:aqark/models/color.dart';
import 'package:flutter/material.dart';

class icons_info extends StatelessWidget {
  const icons_info({
    super.key, required this.iconData,
  });
final IconData iconData;

  @override
  Widget build(BuildContext context) {
    return Container(
     height: 35,
     width: 35,
     decoration: BoxDecoration(
       shape: BoxShape.circle,
       color: const Color.fromARGB(255, 52, 61, 56)
     ),
     child: Icon(iconData,color: Colors.white,),
    );
  }
}