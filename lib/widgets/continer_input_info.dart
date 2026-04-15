import 'package:aqark/models/color.dart';
import 'package:flutter/material.dart';

class continer_input_info extends StatelessWidget {
  const continer_input_info({
    super.key, required this.iconData, required this.value,
  });
final IconData iconData ;
final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: const Color.fromARGB(255, 50, 61, 55),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            iconData,
            color: AppColor.prim_color,
            size: 25,
          ),
          Text(
             value,
            style: TextStyle(
              fontSize: 15,
              color: AppColor.fiv_color,
            ),
          ),
        ],
      ),
    );
  }
}
