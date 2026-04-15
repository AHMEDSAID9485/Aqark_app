import 'package:aqark/models/color.dart';
import 'package:flutter/material.dart';

class info_real_info extends StatelessWidget {
  const info_real_info({
    super.key, required this.iconData, required this.value,
  });
final IconData iconData;
final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 35,
      width: 100,
      decoration: BoxDecoration(
        color: AppColor.fiv_color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            iconData,
            size: 15,
            color: Colors.black,
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
