class realstate extends info{
final String name , price,location,evlau,size,image;
  realstate({required this.image,required this.name, required this.price, required this.location, required this.evlau, required this.size, required super.name_info, required super.number_phone});
}
class info{
 final String name_info,number_phone;

  info({required this.name_info, required this.number_phone});
 
}
class houses extends realstate{
 final String bads,bahts;
  houses({required this.bads,required this.bahts,required super.name, required super.price, required super.location, required super.evlau, required super.size, required super.image, required super.name_info, required super.number_phone});
}
class villaes extends realstate{
  final String bads,bahts;
  villaes({required this.bads, required this.bahts,required super.name, required super.price, required super.location, required super.evlau, required super.size, required super.image, required super.name_info, required super.number_phone});
}
class eimara extends realstate{
  final String num_floar;
  eimara({required this.num_floar, required super.name, required super.price, required super.location, required super.evlau, required super.size, required super.image, required super.name_info, required super.number_phone});
}
class city {
   final String name;
  final List<houses> housesList;
  final List<villaes> villasList;
  final List<eimara> emaratList;

  city({required this.name, required this.housesList, required this.villasList, required this.emaratList});

}
List <houses> cairo_houses = [
 houses(bads: '3', bahts: '2', name: 'The Glass house', price: '250,000,000', location: 'Cairo - Ataba', evlau: '2.3', size: '2,200', image: 'assets/images/app/housese/cairo/1.jpg', name_info: 'Mohamed Ahmed', number_phone: '0104785328')
 ,houses(bads: '2', bahts: '4', name: 'The Natour house', price: '150,000,00', location: 'Cairo - Shobra', evlau: '2.8', size: '8,200', image: 'assets/images/app/housese/cairo/2.jpg', name_info: 'Ahmed', number_phone: '0104785328')
 ,houses(bads: '4', bahts: '3', name: 'The masr house', price: '280,000,00', location: 'Cairo - malo', evlau: '4.3', size: '6,200', image: 'assets/images/app/housese/cairo/3.jpg', name_info: 'Ahmed', number_phone: '0104785328')
 ,houses(bads: '3', bahts: '2', name: 'The bor house', price: '400,000,00', location: 'Cairo - Ataba', evlau: '4.8', size: '1,200', image: 'assets/images/app/housese/cairo/4.jpg', name_info: 'Mohamed Ahmed', number_phone: '0104785328')
];
List <villaes> cairo_villaes = [
villaes(bads: '4', bahts: '3', name: 'Vallia Nyu', price: '190,000,00', location: 'cairo - Ain-Shames', evlau: '3.4', size: '90,000', image: 'assets/images/app/villa/cairo/1.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),
villaes(bads: '7', bahts: '2', name: 'Vallia iop', price: '290,000,00', location: 'cairo - Ain-Shames', evlau: '4.4', size: '60,000', image: 'assets/images/app/villa/cairo/2.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),
villaes(bads: '8', bahts: '5', name: 'Vallia pty', price: '590,000,00', location: 'cairo - Ain-Shames', evlau: '2.4', size: '70,000', image: 'assets/images/app/villa/cairo/3.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),
villaes(bads: '6', bahts: '3', name: 'Vallia rtu', price: '890,000,00', location: 'cairo - Ain-Shames', evlau: '3.4', size: '80,000', image: 'assets/images/app/villa/cairo/4.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),
];
List <eimara> cairo_em = [
eimara(num_floar: '12', name: 'almonttha', price: '111,000,00', location: 'cairo - 13 omar ben elkatab', evlau: '4.2', size: '88,000', image: 'assets/images/app/building/cairo/1.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),
eimara(num_floar: '8', name: 'ha', price: '121,000,00', location: 'cairo - 13 omar ben elkatab', evlau: '3.2', size: '88,000', image: 'assets/images/app/building/cairo/2.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),
eimara(num_floar: '20', name: 'alAlmaey', price: '251,000,00', location: 'cairo - 13 omar ben elkatab', evlau: '3.2', size: '88,000', image: 'assets/images/app/building/cairo/3.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),
eimara(num_floar: '17', name: 'Masry', price: '951,000,00', location: 'cairo - 13 omar ben elkatab', evlau: '2.2', size: '88,000', image: 'assets/images/app/building/cairo/4.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),
];


List <houses> octobar_housses = [
   houses(bads: '3', bahts: '2', name: 'The Glass house', price: '250,000,00', location: 'octobar - Ataba', evlau: '2.3', size: '2,200', image: 'assets/images/app/housese/octobar/1.jpg', name_info: 'Mohamed Ahmed', number_phone: '0104785328')
 ,houses(bads: '2', bahts: '4', name: 'The Natour house', price: '150,000,00', location: '6th - giza', evlau: '2.8', size: '8,200', image: 'assets/images/app/housese/octobar/2.jpg', name_info: 'Ahmed', number_phone: '0104785328')
 ,houses(bads: '4', bahts: '3', name: 'The masr house', price: '280,000,00', location: 'ocobar - malo', evlau: '4.3', size: '6,200', image: 'assets/images/app/housese/octobar/3.jpg', name_info: 'Ahmed', number_phone: '0104785328')
 ,houses(bads: '3', bahts: '2', name: 'The bor house', price: '400,000,00', location: 'octobar - Ataba', evlau: '4.8', size: '1,200', image: 'assets/images/app/housese/octobar/4.jpg', name_info: 'Mohamed Ahmed', number_phone: '0104785328')
];
List <villaes> octobar_villaes = [
villaes(bads: '4', bahts: '3', name: 'Vallia Nyu', price: '190,000,00', location: 'octobar', evlau: '3.4', size: '90,000', image: 'assets/images/app/villa/octobar/1.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),
villaes(bads: '7', bahts: '2', name: 'Vallia iop', price: '290,000,00', location: 'octobar', evlau: '4.4', size: '60,000', image: 'assets/images/app/villa/octobar/2.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),
villaes(bads: '8', bahts: '5', name: 'Vallia pty', price: '590,000,00', location: 'octobar', evlau: '2.4', size: '70,000', image: 'assets/images/app/villa/octobar/3.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),
villaes(bads: '6', bahts: '3', name: 'Vallia rtu', price: '890,000,00', location: 'octobar', evlau: '3.4', size: '80,000', image: 'assets/images/app/villa/octobar/4.jpg', name_info: 'Omar tarek', number_phone: '0124896341'),

];
List <eimara> octobar_em = [
eimara(num_floar: '12', name: 'almonttha', price: '111,000,00', location: 'octobar - 13 omar ben elkatab', evlau: '4.2', size: '88,000', image: 'assets/images/app/building/octobar/1.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),
eimara(num_floar: '8', name: 'ha', price: '121,000,00', location: 'octobar - 13 omar ben elkatab', evlau: '3.2', size: '88,000', image: 'assets/images/app/building/octobar/2.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),
eimara(num_floar: '20', name: 'alAlmaey', price: '251,000,00', location: 'octobar - 13 omar ben elkatab', evlau: '3.2', size: '88,000', image: 'assets/images/app/building/octobar/3.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),
eimara(num_floar: '17', name: 'Masry', price: '951,000,00', location: 'octobar - 13 omar ben elkatab', evlau: '2.2', size: '88,000', image: 'assets/images/app/building/octobar/4.jpg', name_info: 'Ahmed Saeed', number_phone: '01091843612'),

];

Map<String, city> citiesData = {
  'Cairo': city(
    name: 'Cairo',
    housesList: cairo_houses,
    villasList: cairo_villaes,
    emaratList: cairo_em,
  ),
  'October': city(
    name: 'October',
    housesList: octobar_housses,
    villasList: octobar_villaes,
    emaratList: octobar_em,
  ),
};
enum PropertyType {
  all,
  houses,
  villas,
  building,
}
