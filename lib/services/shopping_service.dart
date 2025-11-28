import '../models/list_item.dart';
import '../models/shopping_list.dart';

class ShoppingService {
  static final ShoppingService _instance = ShoppingService._internal();
  factory ShoppingService() => _instance;
  ShoppingService._internal();

  List<ShoppingList> _shoppingLists = [];
  int _nextListId = 1;
  int _nextItemId = 1;

  // Buscar lista por ID
  ShoppingList? getListById(String listId) {
    try {
      return _shoppingLists.firstWhere((list) => list.id == listId);
    } catch (e) {
      return null;
    }
  }

  List<ShoppingList> get shoppingLists => List.from(_shoppingLists);

  void addShoppingList(ShoppingList list) {
    _shoppingLists.add(list);
    _nextListId++;
  }

  void updateShoppingList(ShoppingList updatedList) {
    final index = _shoppingLists.indexWhere(
      (list) => list.id == updatedList.id,
    );
    if (index != -1) {
      _shoppingLists[index] = updatedList;
      _shoppingLists[index].updateTimestamp();
    }
  }

  void deleteShoppingList(String listId) {
    _shoppingLists.removeWhere((list) => list.id == listId);
  }

  void addItemToList(String listId, ListItem item) {
    final list = _shoppingLists.firstWhere((list) => list.id == listId);
    list.items.add(item);
    list.updateTimestamp();
    _nextItemId++;
  }

  void updateItemInList(String listId, ListItem updatedItem) {
    final list = _shoppingLists.firstWhere((list) => list.id == listId);
    final index = list.items.indexWhere((item) => item.id == updatedItem.id);
    if (index != -1) {
      list.items[index] = updatedItem;
      list.updateTimestamp();
    }
  }

  void deleteItemFromList(String listId, String itemId) {
    final list = _shoppingLists.firstWhere((list) => list.id == listId);
    list.items.removeWhere((item) => item.id == itemId);
    list.updateTimestamp();
  }

  String generateListId() {
    return 'list_${DateTime.now().millisecondsSinceEpoch}_$_nextListId';
  }

  String generateItemId() {
    return 'item_${DateTime.now().millisecondsSinceEpoch}_$_nextItemId';
  }

  // REMOVEMOS as listas de exemplo - agora começa vazio
  void initializeWithSampleData() {
    // Não inicializa com nenhuma lista - começa vazio
    _shoppingLists = [];
  }
}
