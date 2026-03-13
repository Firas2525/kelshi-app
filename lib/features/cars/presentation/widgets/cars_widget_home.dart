// import 'package:flutter/material.dart';

// import '../../../../configs/app_font_style.dart';
// import '../../../../generated/l10n.dart';
// import 'cars_widget_hori_list.dart';

// class CarsWidgetHome extends StatelessWidget {
//   const CarsWidgetHome({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//         child: SingleChildScrollView(
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(left: 15, right: 26),
//               child: Text(
//                 S.of(context).recommended_for_you,
//                 style: AppFontStyle(fontWeight: FontWeight.bold, fontSize: 16)
//                     .getFontStyle(),
//               ),
//             ),
//             SizedBox(height: 15),
//             CarsWidgetHoriList(
//               cars: [
//                 {
//                   'title': 'Toyota Camry',
//                   'price': '\$25,000',
//                   'meta': '20,000 miles, 2022',
//                   'img':
//                       'https://images.unsplash.com/photo-1511919884226-fd3cad34687c'
//                 },
//                 {
//                   'title': 'Honda Civic',
//                   'price': '\$18,900',
//                   'meta': '32,500 miles, 2021',
//                   'img':
//                       'https://images.unsplash.com/photo-1503376780353-7e6692767b70'
//                 },
//                 {
//                   'title': 'BMW 3 Series',
//                   'price': '\$31,400',
//                   'meta': '14,200 miles, 2023',
//                   'img':
//                       'https://images.unsplash.com/photo-1549924231-f129b911e442'
//                 },
//                 {
//                   'title': 'Mercedes C-Class',
//                   'price': '\$33,700',
//                   'meta': '9,800 miles, 2023',
//                   'img':
//                       'https://images.unsplash.com/photo-1493238792000-8113da705763'
//                 },
//                 {
//                   'title': 'Kia Sportage',
//                   'price': '\$21,300',
//                   'meta': '27,000 miles, 2022',
//                   'img':
//                       'https://images.unsplash.com/photo-1517142089942-ba376ce32a2e'
//                 },
//                 {
//                   'title': 'Ford Mustang',
//                   'price': '\$29,900',
//                   'meta': '12,400 miles, 2022',
//                   'img':
//                       'https://images.unsplash.com/photo-1502877338535-766e1452684a'
//                 },
//               ],
//             ),
//             SizedBox(height: 25),
//             Padding(
//               padding: const EdgeInsets.only(left: 15, right: 26),
//               child: Text(
//                 S.of(context).just_list,
//                 style: AppFontStyle(fontWeight: FontWeight.bold, fontSize: 16)
//                     .getFontStyle(),
//               ),
//             ),
//             SizedBox(height: 15),
//             CarsWidgetHoriList(
//                 heightList: 240,
//                 hideFav: true,
//                 widthCar: 240,
//                 cars: [
//                   {
//                     'title': 'Mercedes C-Class',
//                     'price': '\$33,700',
//                     'meta': '9,800 miles, 2023',
//                     'img':
//                         'https://images.unsplash.com/photo-1493238792000-8113da705763'
//                   },
//                   {
//                     'title': 'Ford Mustang',
//                     'price': '\$29,900',
//                     'meta': '12,400 miles, 2022',
//                     'img':
//                         'https://images.unsplash.com/photo-1502877338535-766e1452684a'
//                   },
//                   {
//                     'title': 'Tesla Model S',
//                     'price': '\$52,900',
//                     'meta': '12,100 miles, 2022',
//                     'img':
//                         'https://images.unsplash.com/photo-1525609004556-c46c7d6cf023'
//                   },
//                   {
//                     'title': 'Mini Cooper',
//                     'price': '\$18,300',
//                     'meta': '33,800 miles, 2020',
//                     'img':
//                         'https://images.unsplash.com/photo-1483729558449-99ef09a8c325'
//                   },
//                   {
//                     'title': 'Alfa Romeo Giulia',
//                     'price': '\$27,400',
//                     'meta': '23,900 miles, 2021',
//                     'img':
//                         'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7'
//                   },
//                 ])
//           ],
//         ),
//       ),
//     ));
//   }
// }
