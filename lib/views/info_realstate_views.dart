import 'package:aqark/models/color.dart';
import 'package:aqark/models/mod.dart';
import 'package:aqark/widgets/continer_input_info.dart';
import 'package:aqark/widgets/icon_button.dart';
import 'package:aqark/widgets/icons_info.dart';
import 'package:aqark/widgets/info_real_info.dart';
import 'package:flutter/material.dart';

class InfoRealstate extends StatelessWidget {
  const InfoRealstate({super.key, required this.real});
  final realstate real;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 46, 57, 50),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 300,
                width: 400,
                child: Image.asset(real.image, fit: BoxFit.cover),
              ),
              Positioned(
                top: 15,
                left: 20,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: icons_info(iconData: Icons.arrow_back_outlined),
                    ),
                    SizedBox(width: 215),
                    icons_info(iconData: Icons.share),
                    SizedBox(width: 6),
                    icons_info(iconData: Icons.info),
                  ],
                ),
              ),
              Positioned(
                bottom: 15,
                left: 10,
                child: Container(
                  alignment: Alignment.center,
                  height: 20,
                  width: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColor.prim_color,
                  ),
                  child: Text(
                    'For Sale',
                    style: TextStyle(fontSize: 12, color: AppColor.for_color),
                  ),
                ),
              ),
            ],
          ),
          Container(
            width: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: AppColor.for_color,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        ' \$' + real.price,
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColor.fiv_color,
                        ),
                      ),
                      SizedBox(width: 110),
                      Icon(Icons.star, size: 20, color: Colors.amber),
                      Text(
                        real.evlau + '(24)',
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColor.third_color,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    ' ' + real.name,
                    style: TextStyle(fontSize: 17, color: AppColor.fiv_color),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 25,
                        color: AppColor.fiv_color,
                      ),
                      Text(
                        real.location,
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColor.third_color,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      continer_input_info(
                        iconData: Icons.local_taxi_outlined,
                        value: '28 min',
                      ),
                      continer_input_info(
                        iconData: Icons.bathtub_sharp,
                        value: '4bath',
                      ),
                      continer_input_info(
                        iconData: Icons.area_chart_outlined,
                        value: real.size,
                      ),
                      continer_input_info(
                        iconData: Icons.home,
                        value: '2garage',
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Descrption',
                    style: TextStyle(fontSize: 20, color: AppColor.fiv_color),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Experience luxury living in this luxury living in this stunning modern',
                    style: TextStyle(fontSize: 10, color: AppColor.third_color),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          child: Image.asset(
                            'assets/images/basic/login_app.png',
                          ),
                        ),
                        SizedBox(width: 9),
                        Container(
                          alignment: Alignment.center,
                          height: 40,
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColor.prim_color,
                          ),
                          child: Text(
                            real.name_info,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        icon_button(),
                        SizedBox(width: 7,),
                        info_real_info(iconData: Icons.messenger,value: 'WhatsApp',),
                        SizedBox(width: 7,),
                        info_real_info(iconData: Icons.phone,value: 'Call',),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

