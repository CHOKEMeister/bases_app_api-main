// To parse this JSON data, do
//
//     final categorie = categorieFromJson(jsonString);

import 'dart:convert';

List<Categorie> categoriesFromJson(String str) 
  => List<Categorie>.from(json.decode(str).map((x) => Categorie.fromJson(x)));


Categorie categorieFromJson(String str) => Categorie.fromJson(json.decode(str));

String categorieToJson(Categorie data) => json.encode(data.toJson());

class Categorie {
    String libelle;
    String imageUrl;

    Categorie({
        required this.libelle,
        required this.imageUrl,
    });

    factory Categorie.fromJson(Map<String, dynamic> json) => Categorie(
        libelle: json["libelle"],
        imageUrl: json["imageUrl"],
    );

    Map<String, dynamic> toJson() => {
        "libelle": libelle,
        "imageUrl": imageUrl,
    };
}