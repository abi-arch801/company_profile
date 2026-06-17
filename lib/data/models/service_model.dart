import 'package:flutter/material.dart';

class ServiceModel {
  final String id;
  final String title;
  final String description;
  final String detail;
  final IconData icon;
  final List<String> steps;
  final String duration;
  final List<String> deliverables;

  const ServiceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.detail,
    required this.icon,
    required this.steps,
    this.duration = '',
    this.deliverables = const [],
  });
}
