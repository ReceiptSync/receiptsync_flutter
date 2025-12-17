import 'package:flutter/material.dart';

class QuestionsModel {
  final String id;
  final String title;
  final String? image;
  final QuestionType type;
  final List<String> options;
  List<Widget?>? optionsImages;
  final int? max;
  bool alignCenter = false; //FOR FRONTEND SIDE
  final bool? showCheck; //FOR FRONTEND SIDE
  bool textBig = false; //FOR FRONTEND SIDE

  QuestionsModel({
    required this.id,
    required this.title,
    this.image,
    required this.type,
    required this.options,
    this.optionsImages,
    this.max,
    this.alignCenter = false,
    this.showCheck,
    this.textBig = false,
  });

  factory QuestionsModel.fromJson(Map<String, dynamic> json) => QuestionsModel(
    id: json["id"],
    title: json["title"],
    image: json["image"],
    type: json["type"],
    options: json["options"] == null ? [] : List<String>.from(json["options"]!.map((x) => x)),
    max: json["max"],
  );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    // data['id'] = this.id;
    // data['title'] = this.title;
    // data['type'] = this.type;
    // data['options'] = this.options;
    // data['max'] = this.max;
    data['question'] = this.title;
    data['answers'] = this.options;
    return data;
  }
}

enum QuestionType { single, multi }
