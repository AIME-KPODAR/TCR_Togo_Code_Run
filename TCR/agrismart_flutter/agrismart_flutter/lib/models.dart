import 'package:flutter/material.dart';

enum RiskKind { danger, warn, eco }

class Risk {
  const Risk({required this.kind, required this.icon, required this.title, required this.description});
  final RiskKind kind;
  final String icon, title, description;
}

class Product {
  const Product({
    required this.emoji,
    required this.name,
    required this.type,
    required this.category,
    required this.dosage,
    required this.period,
    required this.protection,
    required this.usage,
    required this.risks,
  });
  final String emoji, name, type, category, dosage, period, usage;
  final List<String> protection;
  final List<Risk> risks;
}

class Disease {
  const Disease({
    required this.emoji,
    required this.name,
    required this.latinName,
    required this.crop,
    required this.remedies,
  });
  final String emoji, name, latinName, crop;
  final List<String> remedies;
}

class CropStage {
  const CropStage({required this.name, required this.period, required this.color, required this.description});
  final String name, period, description;
  final Color color;
}

class Crop {
  const Crop({
    required this.emoji,
    required this.name,
    required this.region,
    required this.duration,
    required this.yieldRange,
    required this.water,
    required this.temperature,
    required this.stages,
  });
  final String emoji, name, region, duration, yieldRange, water, temperature;
  final List<CropStage> stages;
}

class MarketPrice {
  const MarketPrice({
    required this.emoji,
    required this.name,
    required this.unit,
    required this.price,
    required this.trend,
  });
  final String emoji, name, unit;
  final int price, trend;
}
