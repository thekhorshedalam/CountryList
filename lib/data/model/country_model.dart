
import 'dart:convert';

CountryModel countryModelFromJson(String str) => CountryModel.fromJson(json.decode(str));

String countryModelToJson(CountryModel data) => json.encode(data.toJson());

class CountryModel {
  Flags flags;
  Name name;

  CountryModel({
    required this.flags,
    required this.name,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
    flags: json["flags"] != null
        ? Flags.fromJson(json["flags"])
        : Flags(png: "", svg: "", alt: ""),
    name: json["name"] != null
        ? Name.fromJson(json["name"])
        : Name(common: "", official: ""),
  );

  Map<String, dynamic> toJson() => {
    "flags": flags.toJson(),
    "name": name.toJson(),
  };
}

class Flags {
  String png;
  String svg;
  String alt;

  Flags({
    required this.png,
    required this.svg,
    required this.alt,
  });

  factory Flags.fromJson(Map<String, dynamic> json) => Flags(
    png: json["png"]?? "",
    svg: json["svg"]?? "",
    alt: json["alt"]?? "",
  );

  Map<String, dynamic> toJson() => {
    "png": png,
    "svg": svg,
    "alt": alt,
  };
}

class Name {
  String common;
  String official;
 // NativeName nativeName;

  Name({
    required this.common,
    required this.official,
   // required this.nativeName,
  });

  factory Name.fromJson(Map<String, dynamic> json) => Name(
    common: json["common"]?? "",
    official: json["official"]?? "",
   // nativeName: NativeName.fromJson(json["nativeName"]),
  );

  Map<String, dynamic> toJson() => {
    "common": common,
    "official": official,
   // "nativeName": nativeName.toJson(),
  };
}


