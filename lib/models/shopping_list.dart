import 'list_item.dart';

class ShoppingList {
  String id;
  String title;
  String? description;
  List<ListItem> items;
  DateTime createdAt;
  DateTime? updatedAt;
  String color;

  ShoppingList({
    required this.id,
    required this.title,
    this.description,
    required this.items,
    required this.createdAt,
    this.updatedAt,
    this.color = 'blue',
  });

  int get totalItems => items.length;

  int get completedItems {
    return items.where((item) => item.isCompleted).length;
  }

  double get progressPercentage {
    return totalItems > 0 ? completedItems / totalItems : 0;
  }

  double get totalValue {
    return items.fold(0, (sum, item) {
      return sum + (item.price * item.quantity);
    });
  }

  double get completedValue {
    return items.fold(0, (sum, item) {
      if (item.isCompleted) {
        return sum + (item.price * item.quantity);
      }
      return sum;
    });
  }

  void updateTimestamp() {
    updatedAt = DateTime.now();
  }
}
