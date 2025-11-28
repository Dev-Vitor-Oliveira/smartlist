class ListItem {
  String id;
  String name;
  int quantity;
  double price;
  bool isCompleted;
  String category;
  String? notes;
  int priority; // 1 = Baixa, 2 = Média, 3 = Alta

  ListItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    required this.category,
    this.isCompleted = false,
    this.notes,
    this.priority = 2,
  });

  double get totalPrice => price * quantity;
}
