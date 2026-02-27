import 'package:flutter/material.dart';

IconData iconForName(String name) {
  switch (name.toLowerCase()) {

    
    case 'dry fruits':
      return Icons.eco_rounded;

    case 'nuts':
      return Icons.grain_rounded;

    case 'whole spices':
      return Icons.spa_rounded;

    case 'healthy seeds':
      return Icons.energy_savings_leaf_rounded;

    case 'b2b & wholesale':
      return Icons.business_center_rounded;

    case 'subscription':
      return Icons.autorenew_rounded;

    case 'gifting':
      return Icons.card_giftcard_rounded;

    case 'store':
      return Icons.storefront_rounded;

    default:
      return Icons.category_rounded;
  }
}