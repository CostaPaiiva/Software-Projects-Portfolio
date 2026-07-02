import 'package:clareza_financeira/core/utils/json_parsers.dart';
import 'package:flutter/material.dart';

enum CategoryType { income, expense }

class Category {
  final String id;
  final String name;
  final CategoryType type;
  final String icon;
  final String color;

  Category({
    required this.id,
    required this.name,
    required this.type,
    this.icon = 'default',
    this.color = '#9E9E9E', // Grey
  });

  Category copyWith({
    String? id,
    String? name,
    CategoryType? type,
    String? icon,
    String? color,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      color: color ?? this.color,
    );
  }

  Color get colorValue {
    final buffer = StringBuffer();
    if (color.length == 6 || color.length == 7) buffer.write('ff');
    buffer.write(color.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  IconData get iconData {
    return iconMap[icon] ?? Icons.category;
  }

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: parseJsonString(json['id']),
      name: parseJsonString(json['name']),
      type: parseJsonString(json['type']).toLowerCase() == 'income'
          ? CategoryType.income
          : CategoryType.expense,
      icon: parseJsonString(json['icon'], fallback: 'default'),
      color: parseJsonString(json['color'], fallback: '#9E9E9E'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'type': type == CategoryType.income ? 'INCOME' : 'EXPENSE',
      'icon': icon,
      'color': color,
    };
  }

  // Static map for icons
  static final Map<String, IconData> iconMap = {
    'default': Icons.category,
    'food': Icons.restaurant,
    'transport': Icons.directions_car,
    'home': Icons.home,
    'shopping': Icons.shopping_cart,
    'health': Icons.favorite,
    'leisure': Icons.sports_esports,
    'work': Icons.work,
    'salary': Icons.account_balance_wallet,
    'investment': Icons.trending_up,
  };
}

