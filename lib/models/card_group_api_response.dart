
import 'dart:convert';

List<CardGroupApiResponse> cardGroupApiResponseFromJson(String str) => List<CardGroupApiResponse>.from(json.decode(str).map((x) => CardGroupApiResponse.fromJson(x)));

String cardGroupApiResponseToJson(List<CardGroupApiResponse> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CardGroupApiResponse {
  int id;
  String slug;
  dynamic title;
  dynamic formattedTitle;
  dynamic description;
  dynamic formattedDescription;
  dynamic assets;
  List<HcGroup> hcGroups;

  CardGroupApiResponse({
    required this.id,
    required this.slug,
    required this.title,
    required this.formattedTitle,
    required this.description,
    required this.formattedDescription,
    required this.assets,
    required this.hcGroups,
  });

  factory CardGroupApiResponse.fromJson(Map<String, dynamic> json) => CardGroupApiResponse(
    id: json["id"],
    slug: json["slug"],
    title: json["title"],
    formattedTitle: json["formatted_title"],
    description: json["description"],
    formattedDescription: json["formatted_description"],
    assets: json["assets"],
    hcGroups: List<HcGroup>.from(json["hc_groups"].map((x) => HcGroup.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "slug": slug,
    "title": title,
    "formatted_title": formattedTitle,
    "description": description,
    "formatted_description": formattedDescription,
    "assets": assets,
    "hc_groups": List<dynamic>.from(hcGroups.map((x) => x.toJson())),
  };
}

class HcGroup {
  int id;
  String name;
  String designType;
  int cardType;
  List<CardData> cards;
  bool isScrollable;
  num? height;
  bool isFullWidth;
  String? slug;
  int level;

  HcGroup({
    required this.id,
    required this.name,
    required this.designType,
    required this.cardType,
    required this.cards,
    required this.isScrollable,
    this.height,
    required this.isFullWidth,
    this.slug,
    required this.level,
  });

  factory HcGroup.fromJson(Map<String, dynamic> json) => HcGroup(
    id: json["id"],
    name: json["name"],
    designType: json["design_type"],
    cardType: json["card_type"],
    cards: List<CardData>.from(json["cards"].map((x) => CardData.fromJson(x))),
    isScrollable: json["is_scrollable"],
    height: json["height"],
    isFullWidth: json["is_full_width"],
    slug: json["slug"],
    level: json["level"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "design_type": designType,
    "card_type": cardType,
    "cards": List<dynamic>.from(cards.map((x) => x.toJson())),
    "is_scrollable": isScrollable,
    "height": height,
    "is_full_width": isFullWidth,
    "slug": slug,
    "level": level,
  };
}

class CardData {
  int id;
  String name;
  String slug;
  String? title;
  Formatted? formattedTitle;
  List<dynamic> positionalImages;
  List<dynamic> components;
  String? url;
  BgImage? bgImage;
  List<Cta>? cta;
  bool isDisabled;
  bool isShareable;
  bool isInternal;
  BgImage? icon;
  String? bgColor;
  int? iconSize;
  BgGradient? bgGradient;
  String? description;
  Formatted? formattedDescription;

  CardData({
    required this.id,
    required this.name,
    required this.slug,
    this.title,
    this.formattedTitle,
    required this.positionalImages,
    required this.components,
    this.url,
    this.bgImage,
    this.cta,
    required this.isDisabled,
    required this.isShareable,
    required this.isInternal,
    this.icon,
    this.bgColor,
    this.iconSize,
    this.bgGradient,
    this.description,
    this.formattedDescription,
  });

  factory CardData.fromJson(Map<String, dynamic> json) => CardData(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    title: json["title"],
    formattedTitle: json["formatted_title"] == null ? null : Formatted.fromJson(json["formatted_title"]),
    positionalImages: List<dynamic>.from(json["positional_images"].map((x) => x)),
    components: List<dynamic>.from(json["components"].map((x) => x)),
    url: json["url"],
    bgImage: json["bg_image"] == null ? null : BgImage.fromJson(json["bg_image"]),
    cta: json["cta"] == null ? [] : List<Cta>.from(json["cta"]!.map((x) => Cta.fromJson(x))),
    isDisabled: json["is_disabled"],
    isShareable: json["is_shareable"],
    isInternal: json["is_internal"],
    icon: json["icon"] == null ? null : BgImage.fromJson(json["icon"]),
    bgColor: json["bg_color"],
    iconSize: json["icon_size"],
    bgGradient: json["bg_gradient"] == null ? null : BgGradient.fromJson(json["bg_gradient"]),
    description: json["description"],
    formattedDescription: json["formatted_description"] == null ? null : Formatted.fromJson(json["formatted_description"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "title": title,
    "formatted_title": formattedTitle?.toJson(),
    "positional_images": List<dynamic>.from(positionalImages.map((x) => x)),
    "components": List<dynamic>.from(components.map((x) => x)),
    "url": url,
    "bg_image": bgImage?.toJson(),
    "cta": cta == null ? [] : List<dynamic>.from(cta!.map((x) => x.toJson())),
    "is_disabled": isDisabled,
    "is_shareable": isShareable,
    "is_internal": isInternal,
    "icon": icon?.toJson(),
    "bg_color": bgColor,
    "icon_size": iconSize,
    "bg_gradient": bgGradient?.toJson(),
    "description": description,
    "formatted_description": formattedDescription?.toJson(),
  };
}

class BgGradient {
  int angle;
  List<String> colors;

  BgGradient({
    required this.angle,
    required this.colors,
  });

  factory BgGradient.fromJson(Map<String, dynamic> json) => BgGradient(
    angle: json["angle"],
    colors: List<String>.from(json["colors"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "angle": angle,
    "colors": List<dynamic>.from(colors.map((x) => x)),
  };
}

class BgImage {
  String imageType;
  String imageUrl;
  double aspectRatio;

  BgImage({
    required this.imageType,
    required this.imageUrl,
    required this.aspectRatio,
  });

  factory BgImage.fromJson(Map<String, dynamic> json) => BgImage(
    imageType: json["image_type"],
    imageUrl: json["image_url"],
    aspectRatio: json["aspect_ratio"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "image_type": imageType,
    "image_url": imageUrl,
    "aspect_ratio": aspectRatio,
  };
}

class Cta {
  String text;
  String type;
  String bgColor;
  bool isCircular;
  bool isSecondary;
  int strokeWidth;
  String? url;

  Cta({
    required this.text,
    required this.type,
    required this.bgColor,
    required this.isCircular,
    required this.isSecondary,
    required this.strokeWidth,
    this.url,
  });

  factory Cta.fromJson(Map<String, dynamic> json) => Cta(
    text: json["text"],
    type: json["type"],
    bgColor: json["bg_color"],
    isCircular: json["is_circular"],
    isSecondary: json["is_secondary"],
    strokeWidth: json["stroke_width"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "text": text,
    "type": type,
    "bg_color": bgColor,
    "is_circular": isCircular,
    "is_secondary": isSecondary,
    "stroke_width": strokeWidth,
    "url": url,
  };
}

class Formatted {
  String text;
  String align;
  List<Entity> entities;

  Formatted({
    required this.text,
    required this.align,
    required this.entities,
  });

  factory Formatted.fromJson(Map<String, dynamic> json) => Formatted(
    text: json["text"],
    align: json["align"],
    entities: List<Entity>.from(json["entities"].map((x) => Entity.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "text": text,
    "align": align,
    "entities": List<dynamic>.from(entities.map((x) => x.toJson())),
  };
}

class Entity {
  String? text;
  String type;
  String? color;
  String fontStyle;
  String fontFamily;
  int? fontSize;
  String? url;

  Entity({
    this.text,
    required this.type,
    this.color,
    required this.fontStyle,
    required this.fontFamily,
    this.fontSize,
    this.url,
  });

  factory Entity.fromJson(Map<String, dynamic> json) => Entity(
    text: json["text"],
    type: json["type"],
    color: json["color"],
    fontStyle: json["font_style"],
    fontFamily: json["font_family"],
    fontSize: json["font_size"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "text": text,
    "type": type,
    "color": color,
    "font_style": fontStyle,
    "font_family": fontFamily,
    "font_size": fontSize,
    "url": url,
  };
}
