import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/products/presentation/widgets/object_detail_body.dart';
import 'package:super_app/features/property/presentation/controller/prop_bloc.dart';

import '../../../../core/services/services_locator.dart';

class ObjectDetailScreen extends StatefulWidget {
  const ObjectDetailScreen({super.key});
  static const route = '/ObjectDetailScreen';

  @override
  State<ObjectDetailScreen> createState() => _ObjectDetailScreenState();
}

class _ObjectDetailScreenState extends State<ObjectDetailScreen> {
  ObjectDetailArgu arguments =
      ObjectDetailArgu(id: -1, objectType: ObjectType.property);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      arguments = ObjectDetailArgu.fromArgu(args);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PropBloc>(),
      child: BlocBuilder<PropBloc, PropState>(builder: (context, state) {
        return ObjectDetailBody(
            isLaoding: state.objectRequestState == RequestState.loading,
            objectID: arguments.id,
            objectType: arguments.objectType,
            propDetailModel: state.propDetailModel);
      }),
    );
  }
}

// class ObjDetailClinic extends StatelessWidget {
//   const ObjDetailClinic({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Divider(
//           color: Colors.white.withValues(alpha: 0.2),
//         ),
//         SizedBox(height: 15),
//         GWidgetDates(showStatus: true),
//         SizedBox(height: 15),
//         Divider(
//           color: Colors.white.withValues(alpha: 0.2),
//         ),
//         SizedBox(height: 10),
//         ObjDWidgetReview(),
//       ],
//     );
//   }
// }

// class ObjDetailSalon extends StatelessWidget {
//   const ObjDetailSalon({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         GWidgetDivider(),
//         SizedBox(height: 15),
//         FiltWidgetOptions(
//             title: 'Choose the service you want',
//             showDivider: false,
//             padding: 0,
//             texts: [
//               'Haircut',
//               'Hair Styling',
//               'Hair Coloring',
//               'Makeup',
//               'Massage',
//               'Skin Care',
//               'Beard Grooming',
//               'Bridal Services',
//               'Waxing & Hair Removal',
//               'Henna',
//               'Nail Services',
//               'Facial Treatments'
//             ],
//             pickedIndex: -1,
//             onPress: (index) {}),
//         SizedBox(height: 15),
//         Divider(
//           color: Colors.white.withValues(alpha: 0.2),
//         ),
//         SizedBox(height: 15),
//         GWidgetDates(showStatus: true),
//         SizedBox(height: 15),
//         Divider(
//           color: Colors.white.withValues(alpha: 0.2),
//         ),
//         SizedBox(height: 10),
//         ObjDWidgetReview(),
//       ],
//     );
//   }
// }

class ObjectDetailArgu {
  final int id;
  final ObjectType objectType;

  ObjectDetailArgu({required this.id, required this.objectType});

  Map<String, dynamic> toArgu() => {'id': id, 'objectType': objectType};

  factory ObjectDetailArgu.fromArgu(Map<String, dynamic> argu) {
    return ObjectDetailArgu(id: argu['id'], objectType: argu['objectType']);
  }
}
