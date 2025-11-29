import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OnboardingModel {

  String? title;
  String? imageurl;
  String? desc;
  IconData iconData;
  OnboardingModel({
    required this.title,
    required this.desc,
    required this.imageurl,
    required this.iconData
});
}