// import 'package:flutter/material.dart';

// import 'cars_widget_card.dart';

// // ==> paste the CarCard from earlier here <==

// class CarsWidgetHoriList extends StatefulWidget {
//   const CarsWidgetHoriList(
//       {super.key,
//       this.heightList = 190,
//       this.widthCar = 160,
//       required this.cars,
//       this.hideFav = false});
//   final double heightList;
//   final double widthCar;
//   final List<Map<String, String>> cars;
//   final bool hideFav;

//   @override
//   State<CarsWidgetHoriList> createState() => _CarsWidgetHoriListState();
// }

// class _CarsWidgetHoriListState extends State<CarsWidgetHoriList> {
//   // favorites by index
//   final Set<int> fav = {0, 2}; // pre-favorited examples

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: widget.heightList, // adjust to your design
//       child: ListView.separated(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         scrollDirection: Axis.horizontal,
//         itemCount: widget.cars.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 12),
//         itemBuilder: (context, i) {
//           final c = widget.cars[i];
//           return CarsWidgetCard(
//             width: widget.widthCar,
//             hideFav: widget.hideFav,
//             imageUrl: c['img']!,
//             title: c['title']!,
//             priceText: c['price']!,
//             metaText: c['meta']!,
//             isFavorite: fav.contains(i),
//             onToggleFavorite: () {
//               setState(() {
//                 fav.contains(i) ? fav.remove(i) : fav.add(i);
//               });
//             },
//           );
//         },
//       ),
//     );
//   }
// }
