import 'package:aqark/models/color.dart';
import 'package:aqark/models/mod.dart';
import 'package:aqark/views/info_realstate_views.dart';
import 'package:aqark/widgets/icon_button.dart';
import 'package:flutter/material.dart';

class real_state_con extends StatelessWidget {
  const real_state_con({super.key, required this.show, required this.index});

  final List<realstate> show;
  final int index;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (c){
          return InfoRealstate(real: show[index],);
        }));
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 6, right: 6, bottom: 15),
        child: Stack(
          children: [
            Container(
              width: 350,
              height: 410,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: AppColor.for_color,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                    child: Image.asset(
                      show[index].image,
                      height: 280,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, top: 10),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Text(
                                  show[index].name,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                // stack
                              ],
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  color: AppColor.third_color,
                                  size: 20,
                                ),
                                Text(
                                  show[index].location,
                                  style: TextStyle(
                                    color: AppColor.third_color,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 25),
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: Icon(
                                      Icons.bed_sharp,
                                      size: 20,
                                      color: AppColor.third_color,
                                    ),
                                  ),
                                  Text(
                                    '4',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: AppColor.prim_color,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: Text(
                                      'Bades',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: AppColor.third_color,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: Icon(
                                      Icons.bathtub_sharp,
                                      size: 20,
                                      color: AppColor.third_color,
                                    ),
                                  ),
                                  Text(
                                    '2',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: AppColor.prim_color,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: Text(
                                      'Baths',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: AppColor.third_color,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: Icon(
                                      Icons.area_chart,
                                      size: 20,
                                      color: AppColor.third_color,
                                    ),
                                  ),
                                  Text(
                                    show[index].size,
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: AppColor.prim_color,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: Text(
                                      'sqft',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: AppColor.third_color,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
           Positioned(
              top: 289,
              left: 250,
              child: Container(
                height: 34,
                width: 63,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 13, 15, 14),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, size: 20, color: AppColor.prim_color),
                    SizedBox(width: 3),
                    Text(
                      show[index].evlau,
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ],
                ),
              ),
            ),
          Positioned(
            left: 6,
      
            top: 17,
            child:  Row(
              children: [
                Container(
                    alignment: Alignment.center,
                    height: 30,
                    width: 110,
                    decoration: BoxDecoration(
                      color: AppColor.prim_color,
                      borderRadius: BorderRadius.circular(14)
                    ),
                    child: Text('\$ '+show[index].price,style: TextStyle(
                      fontSize: 15,
                      color: AppColor.for_color
                    ),),
                   ),
             SizedBox(width: 150,),
              icon_button()
              ],
            ))
          ],
        ),
      ),
    );
  }
}

