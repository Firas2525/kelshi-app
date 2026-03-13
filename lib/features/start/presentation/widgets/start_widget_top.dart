import 'dart:convert';
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import '../../../../core/services/services_locator.dart';
import '../../../search/data/models/suggestion_model.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:super_app/app.dart';

import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../../core/utils/enums.dart';
import 'package:http/http.dart' as http;

import '../../../cars/presentation/screens/cars_scr.dart';
import '../../../home/presentation/screens/home_scr.dart';
import '../../../home_service/presentation/screens/hs_categories_scr.dart';
import '../../../search/presentation/controller/search_bloc.dart';

class StartWidgetTop extends StatefulWidget {
  const StartWidgetTop({
    super.key,
    required this.onSearch,
    required this.onCategoryChanged,
    required this.selectedCategory,
    required this.categories,
  });

  final Function(String value) onSearch;
  final Function(ObjectType? category) onCategoryChanged;
  final ObjectType? selectedCategory;
  final List<Map> categories;

  Future<Position> _getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error("Location services are disabled.");
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Location permission denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error("Location permissions are permanently denied.");
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<Map<String, String>> getCountryAndCity() async {
    Position pos = await _getLocation();

    List<Placemark> placemarks = await placemarkFromCoordinates(
      pos.latitude,
      pos.longitude,
      localeIdentifier: "ar",
    );

    Placemark place = placemarks.first;
    print(place);
    print(place.country.toString());
    return {
      "country": place.country ?? "",
      "city": place.locality ?? place.subAdministrativeArea ?? ""
    };
  }

  ObjectType _mapIndexToObjectType(int i) {
    try {
      final v = categories[i]['objectType'];
      if (v is ObjectType) return v;
    } catch (_) {}
    // fallback: map known indices
    switch (i) {
      case 0:
        return ObjectType.property;
      case 1:
        return ObjectType.salon;
      case 2:
        return ObjectType.cars;
      case 3:
        return ObjectType.healthcare;
      default:
        return ObjectType.property;
    }
  }

  String _getSelectedName() {
    try {
      final match = categories.firstWhere((c) {
        final idx = categories.indexOf(c);
        final ot = (c['objectType'] is ObjectType)
            ? c['objectType'] as ObjectType
            : _mapIndexToObjectType(idx);
        return ot == selectedCategory;
      });
      return match['text'] ?? '';
    } catch (_) {
      return '';
    }
  }

  @override
  State<StartWidgetTop> createState() => _StartWidgetTopState();
}

class _StartWidgetTopState extends State<StartWidgetTop> with RouteAware {
  String city = "";
  String country = "";

  final TextEditingController _searchController = TextEditingController();
  String _keyword = '';
  Timer? _suggestionsDebounce;

  // Local suggestions fallback when SearchBloc is not available
  List<SuggestionModel> _localSuggestions = [];
  bool _isLocalSuggestionsLoading = false;

  // Keys and positioning for overlay suggestions
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _searchFieldKey = GlobalKey();
  double _suggestionsTop = 0.0;
  OverlayEntry? _overlayEntry;
  List<SuggestionModel> _inlineSuggestions = [];

  // Prevent showing suggestions that are stale after a submit
  bool _allowSuggestions = true;



  @override
  void dispose() {
    _removeOverlay();
    _suggestionsDebounce?.cancel();
    _searchController.dispose();
    try {
      App.routeObserver.unsubscribe(this);
    } catch (_) {}
    super.dispose();
  }

  void _removeOverlay() {
    try {
      _overlayEntry?.remove();
    } catch (_) {}
    _overlayEntry = null;
    if (_inlineSuggestions.isNotEmpty) {
      setState(() {
        _inlineSuggestions = [];
      });
    }
  }

  @override
  void didPushNext() {
    _removeOverlay();
  }

  void _updateSuggestionPos() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final stackBox = _stackKey.currentContext?.findRenderObject() as RenderBox?;
      final fieldBox = _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
      if (stackBox != null && fieldBox != null) {
        final fieldOffset = fieldBox.localToGlobal(Offset.zero, ancestor: stackBox);
        final newTop = fieldOffset.dy + fieldBox.size.height;
        if (!mounted) return;
        setState(() {
          _suggestionsTop = newTop;
        });
      }
    });
  }

  void _showOverlay(List<SuggestionModel> suggestions) {
    _removeOverlay();

    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) {
      // don't show suggestions if the current route is not active
      return;
    }
    if (!_allowSuggestions) return;

    final fieldBox = _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
    final overlay = Overlay.of(context)?.context.findRenderObject() as RenderBox?;
    if (fieldBox != null && overlay != null) {
      final fieldOffset = fieldBox.localToGlobal(Offset.zero, ancestor: overlay);
      final left = fieldOffset.dx;
      final top = fieldOffset.dy + fieldBox.size.height;
      final width = fieldBox.size.width;
      final maxHeight = min(280.0, MediaQuery.of(context).size.height * 0.5);

      _overlayEntry = OverlayEntry(builder: (context) {
        return Positioned(
          left: left,
          top: top,
          width: width,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              height: maxHeight,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                physics: ClampingScrollPhysics(),
                itemCount: suggestions.length,
                separatorBuilder: (_, __) => Divider(height: 1),
                itemBuilder: (context, index) {
                  final s = suggestions[index];
                  return ListTile(
                    title: Text(s.keyword),
                    trailing: Text('${s.count}'),
                    onTap: () {
                      _searchController.text = s.keyword;
                      widget.onSearch(s.keyword);
                      _removeOverlay();
                      try {
                        context.read<SearchBloc>().add(ClearSuggestionsEvent());
                      } catch (_) {}
                      FocusScope.of(context).unfocus();
                    },
                  );
                },
              ),
            ),
          ),
        );
      });
    }

    try {
      if (_overlayEntry != null && (ModalRoute.of(context)?.isCurrent ?? true)) Overlay.of(context)?.insert(_overlayEntry!);
      return;
    } catch (e) {}

    // fallback to inline
    final routeNow = ModalRoute.of(context);
    if (routeNow != null && !routeNow.isCurrent) return;

    setState(() {
      _inlineSuggestions = suggestions;
    });
    _updateSuggestionPos();
  }

  Future<void> getCityFromAPI(double lat, double lng) async {
    final url = Uri.parse(
      "https://nominatim.openstreetmap.org/reverse?format=json&lat=$lat&lon=$lng",
    );

    final response = await http.get(url, headers: {"User-Agent": "FlutterApp"});

    final data = jsonDecode(response.body);

    String thisCountry = data["address"]["country"] ?? "";
    String thisCity = data["address"]["state"] ??
        data["address"]["town"] ??
        data["address"]["village"] ??
        "";
    setState(() {
      country = thisCountry;
      city = thisCity;
    });
    print("Country: $country");
    print("City: $city");
    print(data["address"]);
  }

  Future<void> getCountryAndCity() async {
    // 1) تحقق من الصلاحيات
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      print("تم رفض صلاحيات الموقع نهائيًا.");
      return;
    }
    Position? position;
    try {
      // 2) احصل على الإحداثيات الحالية
      position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {}
    if (position != null) {
      print("Lat: ${position.latitude}, Lng: ${position.longitude}");

      getCityFromAPI(position.latitude, position.longitude);
    }
  }

  @override
  void initState() {
    getCountryAndCity();
    // TODO: implement initState
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      App.routeObserver.subscribe(this, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider
        .of(context)
        .isLight;
    final hasSearchBloc = context.findAncestorWidgetOfExactType<BlocProvider<SearchBloc>>() != null;

    final widgetTree = SizedBox(
      height: 150,
      child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // Container(
              //   width: double.infinity,
              //   height: 180,
              //   decoration: BoxDecoration(
              //       gradient: RadialGradient(colors: [
              //     Color(0XFF2A2A2A).withValues(alpha: 0.6),
              //     Color(0XFF2A2A2A),
              //   ])),
              // ),
              //FancyHeader(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Image(
                          image: AssetImage(ImgAsset.locationIcon),
                          color: AppColors.primary,
                          height: 30,
                          width: 30,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(S
                                  .of(context)
                                  .location,
                                  style: AppFontStyle(
                                      color: isLight
                                          ? Colors.black.withOpacity(0.6)
                                          : Colors.white.withOpacity(0.6),
                                      fontSize: 12)
                                      .getFontStyle()),
                              Text(city == "" ? "غير محدد" : "$city , $country",
                                  style: AppFontStyle(
                                      color:
                                      isLight ? Colors.black : Colors.white,
                                      fontSize: 12)
                                      .getFontStyle()),
                            ],
                          ),
                        ),
                        /*CircleAvatar(
                      radius: 24,
                      backgroundColor: isLight
                          ? Colors.white
                          : Theme.of(context).scaffoldBackgroundColor,
                      child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Image.asset(
                            ImgAsset.notificationIcon,
                            color: Colors.grey,
                          )),
                    ),*/
                        SizedBox(
                          height: 50,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
              // Inline fallback suggestions are rendered as sibling to Padding below
                            Expanded(
                              child: SingleChildScrollView(
                        physics: NeverScrollableScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GStartWidgetSearchTxtField(
                              key: _searchFieldKey,
                              radius: 15,
                              openDrawer: () {},
                              onPressed: null,
                              onSubmitted: (value) {
                                // Cancel pending suggestion fetch and hide any visible suggestions
                                _suggestionsDebounce?.cancel();
                                _removeOverlay();
                                // prevent later-arriving suggestions from showing
                                _allowSuggestions = false;
                                try {
                                  context.read<SearchBloc>().add(ClearSuggestionsEvent());
                                } catch (_) {}
                                FocusScope.of(context).unfocus();
                                widget.onSearch(value);
                              },
                              onChanged: (value) {
                                setState(() {
                                  _keyword = value;
                                  // user typing again -> allow suggestions
                                  _allowSuggestions = true;
                                });
                                _suggestionsDebounce?.cancel();
                                _suggestionsDebounce = Timer(const Duration(
                                    milliseconds: 300), () async {
                                  final hasBloc = context
                                      .findAncestorWidgetOfExactType<
                                      BlocProvider<SearchBloc>>() != null;
                                  if (value
                                      .trim()
                                      .length >= 3) {
                                    if (hasBloc) {
                                      try {
                                        context.read<SearchBloc>().add(
                                            GetSuggestionsEvent(
                                                getSuggestionsUcParameters: GetSuggestionsUcParameters(
                                                    keyWord: value)));
                                      } catch (_) {}
                                      // ensure overlay position will be computed after build
                                      _updateSuggestionPos();
                                    } else {
                                      // local fallback: call usecase directly via service locator
                                      setState(() {
                                        _isLocalSuggestionsLoading = true;
                                        _localSuggestions = [];
                                      });
                                      final result = await sl<
                                          GetSuggestionsUc>().call(
                                          GetSuggestionsUcParameters(
                                              keyWord: value));
                                      result.fold((l) {
                                        setState(() {
                                          _isLocalSuggestionsLoading = false;
                                          _localSuggestions = [];
                                        });
                                      }, (r) {
                                        setState(() {
                                          _isLocalSuggestionsLoading = false;
                                          _localSuggestions = r;
                                        });
                                        if (r.isNotEmpty) _showOverlay(r);
                                      });
                                    }
                                  } else {
                                    if (hasBloc) {
                                      try {
                                        context.read<SearchBloc>().add(
                                            ClearSuggestionsEvent());
                                      } catch (_) {}
                                    } else {
                                      setState(() {
                                        _localSuggestions = [];
                                      });
                                      _removeOverlay();
                                    }
                                  }
                                });
                              },
                              controller: _searchController,
                              showFilters: true,
                              filterWidget: PopupMenuButton<int>(
                                color: AppColors.primary,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: AppColors.primary,
                                  ),
                                  height: 36,
                                  constraints: BoxConstraints(minWidth: 80),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ConstrainedBox(
                                        constraints: BoxConstraints(
                                            maxWidth: 140),
                                        child: Text(
                                          widget.selectedCategory != null
                                              ? widget._getSelectedName()
                                              : S
                                              .of(context)
                                              .select,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 6),
                                      Icon(Icons.arrow_drop_down,
                                          color: Colors.white, size: 20),
                                    ],
                                  ),
                                ),
                                onSelected: (selected) {
                                  print(widget._mapIndexToObjectType(selected));
                                  if (widget._mapIndexToObjectType(selected) ==
                                      ObjectType.property) {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) =>
                                          HomeScr(
                                            index: 0,
                                          ),
                                    ));
                                  } else
                                  if (widget._mapIndexToObjectType(selected) ==
                                      ObjectType.salon) {
                                    Navigator.of(
                                        context)
                                        .push(
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                              HomeScr(
                                                index: 2,
                                              ),
                                        ));
                                  } else
                                  if (widget._mapIndexToObjectType(selected) ==
                                      ObjectType.cars) {
                                    Navigator
                                        .of(context)
                                        .push(
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                              CarsScr(),
                                        ));
                                  } else
                                  if (widget._mapIndexToObjectType(selected) ==
                                      ObjectType.healthcare) {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) =>
                                          HomeScr(
                                            index: 4,
                                          ),
                                    ));
                                  } else
                                  if (widget._mapIndexToObjectType(selected) ==
                                      ObjectType.homeservices) {
                                    Navigator
                                        .of(context)
                                        .push(
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                              HsCategoriesScr(),
                                        ));
                                  }
                                },
                                itemBuilder: (context) {
                                  final List<PopupMenuEntry<int>> items = [];

                                  // Header: Choose category
                                  items.add(PopupMenuItem<int>(
                                    enabled: false,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6.0),
                                      child: Text(
                                        S
                                            .of(context)
                                            .selected_services_types,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ));

                                  // Clear selection option when something is selected
                                  if (widget.selectedCategory != null) {
                                    items.add(PopupMenuItem<int>(
                                      value: -1,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 8, horizontal: 6),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                S
                                                    .of(context)
                                                    .unselect,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ));
                                  }

                                  // Category items
                                  for (var i = 0; i <
                                      widget.categories.length; i++) {
                                    final ot = (widget
                                        .categories[i]['objectType']
                                    is ObjectType)
                                        ? widget
                                        .categories[i]['objectType'] as ObjectType
                                        : widget._mapIndexToObjectType(i);
                                    final bool isActive = ot ==
                                        widget.selectedCategory;

                                    items.add(PopupMenuItem<int>(
                                      value: i,
                                      child: Container(
                                        decoration: isActive
                                            ? BoxDecoration(
                                          color: Colors.white.withOpacity(0.18),
                                          borderRadius: BorderRadius.circular(
                                              8),
                                        )
                                            : null,
                                        padding: EdgeInsets.symmetric(
                                            vertical: 8, horizontal: 6),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                '${widget
                                                    .categories[i]['text']}',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            if (isActive)
                                              Icon(Icons.check,
                                                  color: Colors.white, size: 16)
                                          ],
                                        ),
                                      ),
                                    ));
                                  }

                                  return items;
                                },
                              ),
                              prefix: null,
                            ),
                              SizedBox(height: 80, child: Builder(builder: (context) {
                                // suggestions are shown via overlay; keep inline fallback below
                                return SizedBox.shrink();
                              })),
                          ],
                        ),
                      ),
                    ),

                    /* Align(
              alignment: Alignment.bottomCenter,
              child: Divider(
                color: Colors.white.withOpacity(0.6),
                thickness: 0.1,
                height: 0.1,
              )),*/
                  ],
                ),
              )
            ]));

    if (hasSearchBloc) {
      return BlocListener<SearchBloc, SearchState>(
        listener: (context, state) {
          final bool shouldClear =
              _keyword.trim().length < 3 ||
              state.suggestionsRequestState == RequestState.loading ||
              state.suggestions.isEmpty;

          if (shouldClear) {
            _removeOverlay();
            return;
          }

          _showOverlay(state.suggestions);
        },
        child: widgetTree,
      );
    }

    return widgetTree;
  }
}

class GStartWidgetSearchTxtField extends StatelessWidget {
  const GStartWidgetSearchTxtField({super.key,
    required this.openDrawer,
    this.showFilters = true,
    this.onPressed,
    this.controller,
    this.onSubmitted,
    this.onChanged,
    this.prefix,
    this.filterWidget,
    this.radius = 50});

  final Function() openDrawer;
  final bool showFilters;
  final Widget? prefix;
  final Widget? filterWidget;
  final Function()? onPressed;
  final Function(String value)? onSubmitted;
  final Function(String value)? onChanged;
  final TextEditingController? controller;
  final double radius;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider
        .of(context)
        .isLight;
    return Container(
      height: 50,
      padding: EdgeInsets.only(left: 25, right: 10),
      decoration: BoxDecoration(
          color: isLight
              ? Colors.white
              : Theme
              .of(context)
              .scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
              color: Colors.white.withValues(alpha: 0.5), width: 0.5)),
      child: Row(
        children: [
          // Image.asset(
          //   ImgAsset.searchIcon,
          //   color: isLight ? Colors.black.withValues(alpha: 0.5) : null,
          //   width: 29,
          //   height: 29,
          // ),
          // SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              enabled: onPressed == null,
              onSubmitted: onSubmitted,
              onChanged: onChanged,
              cursorColor: isLight ? Colors.black : Colors.white,
              style: AppFontStyle(
                fontSize: 12.9,
                fontWeight: FontWeight.w400,
              ).getFontStyle(),
              decoration: InputDecoration(
                border: InputBorder.none,
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.white.withOpacity(0.6),
                ),
                hintText: S
                    .of(context)
                    .search_for_anything,
                hintStyle: AppFontStyle(
                  color: isLight
                      ? Colors.black.withValues(alpha: 0.6)
                      : Colors.white.withValues(alpha: 0.6),
                  fontSize: 12.9,
                  keepArabicFont: true,
                  fontWeight: FontWeight.w400,
                ).getFontStyle(),
              ),
            ),
          ),

          if (prefix != null) prefix!,
          if (filterWidget != null)
            filterWidget!
          else
            if (showFilters)
              InkWell(
                onTap: openDrawer,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.primary,
                  ),
                  width: 30,
                  height: 30,
                  child: Icon(
                    Icons.format_align_justify_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              )
        ],
      ),
    );

    
  }
}

class FancyHeader extends StatelessWidget {
  const FancyHeader({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              color: Color(0XFF2A2A2A),
            ),
          ),

          // Half circles in top-left (by placing circles partly outside)
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
          ),
          Positioned(
            top: -25,
            left: -25,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),

          // Your content
          if (child != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: child,
              ),
            ),
        ],
      ),
    );
  }
}
