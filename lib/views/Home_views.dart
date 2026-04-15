import 'package:aqark/models/color.dart';
import 'package:aqark/models/mod.dart';
import 'package:aqark/widgets/continer_cart.dart';

import 'package:aqark/widgets/continer_select.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void setAllData() {
    show = [
      ...selectedCity.housesList,
      ...selectedCity.villasList,
      ...selectedCity.emaratList,
    ];
  }

  void setHousesData() {
    show = selectedCity.housesList;
  }

  void setVillasData() {
    show = selectedCity.villasList;
  }

  void setBuildingData() {
    show = selectedCity.emaratList;
  }

  String selectedCityKey = 'Cairo';
  late city selectedCity;
  PropertyType selectedType = PropertyType.all;
  List<realstate> show = [];
  @override
  void initState() {
    super.initState();
    selectedCity = citiesData[selectedCityKey]!;
    setAllData();
  }

  @override
  Widget build(BuildContext context) {
    selectedCity = citiesData[selectedCityKey]!;
    return Scaffold(
      backgroundColor: AppColor.second_color,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Location',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    DropdownButton<String>(
                      value: selectedCityKey,
                      dropdownColor: const Color(0xFF0F1E17),
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      onChanged: (value) {
                        setState(() {
                          selectedCityKey = value!;
                        });
                      },
                      items:
                          citiesData.keys.map((city) {
                            return DropdownMenuItem(
                              value: city,
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    color: Colors.green,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(city),
                                ],
                              ),
                            );
                          }).toList(),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 20,
                  child: Image.asset(
                    'assets/images/basic/login_app.png',
                    color: const Color.fromARGB(255, 122, 124, 10),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  height: 40,
                  width: 291,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Color.fromARGB(255, 14, 24, 19),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8, right: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Serach address,city,.....',
                          style: TextStyle(
                            color: AppColor.third_color,
                            fontSize: 15,
                          ),
                        ),
                        Icon(
                          Icons.search_rounded,
                          color: AppColor.third_color,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 6),
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 7, 14, 10),
                  child: Icon(
                    Icons.settings_accessibility_outlined,
                    color: AppColor.third_color,
                    size: 30,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    continer_select(
                      name: 'All',
                      isSelected: selectedType == PropertyType.all,
                      onTap: () {
                       // show.addAll(selectedCity.housesList);
                        setState(() {
                          selectedType = PropertyType.all;
                          setAllData();
                        });
                      },
                    ),
                    continer_select(
                      name: 'Houses',
                      isSelected: selectedType == PropertyType.houses,
                      onTap: () {
                        setState(() {
                          selectedType = PropertyType.houses;
                          setHousesData();
                        });
                      },
                    ),
                    continer_select(
                      name: 'Villas',
                      isSelected: selectedType == PropertyType.villas,
                      onTap: () {
                        setState(() {
                          selectedType = PropertyType.villas;
                          setVillasData();
                        });
                      },
                    ),
                    continer_select(
                      name: 'Building',
                      isSelected: selectedType == PropertyType.building,
                      onTap: () {
                        setState(() {
                          selectedType = PropertyType.building;
                          setBuildingData();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            
             Expanded(
      child: ListView.builder(
        itemCount: show.length,
        itemBuilder: (context, index) {
          return real_state_con(show: show,index: index,);
        },
      ),
    ),
          ],
        ),
      ),
    );
  }
}
