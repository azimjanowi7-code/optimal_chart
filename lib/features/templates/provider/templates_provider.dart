import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/templates_edit_screen.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/templates_screen.dart';

class TemplatesProvider extends ChangeNotifier {
  List<TemplatesCard> card = [];
  List<CardExpense> expenseCard = [];
  String mesta = 'ochuk';

  TemplatesProvider() {
    cardtar();
    kard();
    notifyListeners();
  }

  void ochuk() {
    mesta = 'ochuk';
    notifyListeners();
  }

  void janyk() {
    mesta = 'janyk';
    notifyListeners();
  }

  void kard() {
    expenseCard.add(CardExpense(amount: 100, kun: '11.21.2001'));
  }

  void cardtar() {
    card.add(
      TemplatesCard(
        image: 'assets/images/goals.png',
        money: 340,
        name: 'Food',
        operation: 0,
        limit: 300,
      ),
    );
    card.add(
      TemplatesCard(
        image: 'assets/images/settings.png',
        money: 0,
        name: 'Good',
        operation: 0,
      ),
    );
    notifyListeners();
  }

  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex--;
    }

    final item = card.removeAt(oldIndex);
    card.insert(newIndex, item);

    notifyListeners();
  }
}
