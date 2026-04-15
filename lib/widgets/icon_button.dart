import 'package:flutter/material.dart';

class icon_button extends StatefulWidget {
  const icon_button({
    super.key,
  });

  @override
  State<icon_button> createState() => _icon_buttonState();
}

class _icon_buttonState extends State<icon_button> {
  final Color color = Colors.grey;
bool is_selsect = false;
  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      setState(() {
        is_selsect = !is_selsect;
      });
      
    }, icon: Icon(Icons.favorite,color: is_selsect ?Colors.red: Colors.grey ,size: 30,));
  }
}
