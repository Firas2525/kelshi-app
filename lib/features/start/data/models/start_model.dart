import 'package:equatable/equatable.dart';

class StartModel extends Equatable {
  final bool status;
  final String message;
  final HomeData data;

  const StartModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory StartModel.fromJson(Map<String, dynamic> json) {
    return StartModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: HomeData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data.toJson(),
  };

  @override
  List<Object?> get props => [status, message, data];
}
class HomeData extends Equatable {
  final List<AdModel> ads;
  final CategorySection trendingNow;
  final CategorySection browseCategories;

  const HomeData({
    required this.ads,
    required this.trendingNow,
    required this.browseCategories,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) {
    return HomeData(
      ads: (json['ads'] as List? ?? [])
          .map((e) => AdModel.fromJson(e))
          .toList(),
      trendingNow: CategorySection.fromJson(json['trending_now'] ?? {}),
      browseCategories:
      CategorySection.fromJson(json['browse_categories'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'ads': ads.map((e) => e.toJson()).toList(),
    'trending_now': trendingNow.toJson(),
    'browse_categories': browseCategories.toJson(),
  };

  @override
  List<Object?> get props => [ads, trendingNow, browseCategories];
}


class CategorySection extends Equatable {
  final String name;
  final List<CategoryItem> categories;

  const CategorySection({
    required this.name,
    required this.categories,
  });

  factory CategorySection.fromJson(Map<String, dynamic> json) {
    final list = (json['categories'] as List<dynamic>? ?? [])
        .map((e) => CategoryItem.fromJson(e))
        .toList();

    return CategorySection(
      name: json['name'] ?? '',
      categories: list,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'categories': categories.map((e) => e.toJson()).toList(),
  };

  @override
  List<Object?> get props => [name, categories];
}

class CategoryItem extends Equatable {
  final String type;
  final String name;
  final dynamic value;
  final String icon;
  final String bg;

  const CategoryItem({
    required this.type,
    required this.name,
    required this.value,
    required this.icon,
    required this.bg,
  });

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(
      type: json['type'] ?? '',
      name: json['name'] ?? '',
      value: json['value'],
      icon: json['icon'] ?? '',
      bg: json['bg'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'type': type,
    'name': name,
    'value': value,
    'icon': icon,
    'bg': bg,
  };

  @override
  List<Object?> get props => [type, name, value, icon, bg];
}


class AdModel extends Equatable {
  final int id;
  final String title;
  final String description;
  final String subtitle;
  final String? buttonTitle;
  final String background;
  final bool hasButton;
  final String? page;
  final String? linkId;

  const AdModel({
    required this.id,
    required this.title,
    required this.description,
    required this.subtitle,
    required this.buttonTitle,
    required this.background,
    required this.hasButton,
    required this.page,
    required this.linkId,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      subtitle: json["subtitle"] ?? "",
      buttonTitle: json["button_title"],
      background: json["background"] ?? "",
      hasButton: json["has_button"] ?? false,
      page: json["page"],
      linkId: json["link_id"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "subtitle": subtitle,
    "button_title": buttonTitle,
    "background": background,
    "has_button": hasButton,
    "page": page,
    "link_id": linkId,
  };

  @override
  List<Object?> get props =>
      [id, title, description, subtitle, buttonTitle, background, hasButton, page, linkId];
}
