import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';

final List<Offers> offers = [];

//Lista dos produtos no carrinho
ValueNotifier<List<Offers>> cartOffers = ValueNotifier([]);

// ----------------- ValueNotifier global para animação -----------------
ValueNotifier<bool> animateCart = ValueNotifier(false);
ValueNotifier<Map<String, int>> searchCounts = ValueNotifier({});
