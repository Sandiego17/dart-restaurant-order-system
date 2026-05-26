import 'dart:io';

/// =======================
/// SUPER CLASS: MenuItem
/// =======================
class MenuItem {
  // Private properties
  String _name;
  double _price;
  String _category;

  // Constructor
  MenuItem(this._name, this._price, this._category);

  // Getters
  String get name => _name;
  double get price => _price;
  String get category => _category;

  // Method to display menu item
  void displayItem() {
    print(
      'Name: $_name | Category: $_category | Price: ₦${_price.toStringAsFixed(2)}',
    );
  }
}

/// =======================
/// SUBCLASS: Food
/// =======================
class Food extends MenuItem {
  String _portionSize;

  // Constructor
  Food(String name, double price, String portionSize)
    : _portionSize = portionSize,
      super(name, price, 'Food');

  // Getter
  String get portionSize => _portionSize;

  // Override displayItem method
  @override
  void displayItem() {
    print(
      'Food: $name | Portion: $_portionSize | Price: ₦${price.toStringAsFixed(2)}',
    );
  }
}

/// =======================
/// SUBCLASS: Drink
/// =======================
class Drink extends MenuItem {
  String _size;
  bool _isCold;

  // Constructor
  Drink(String name, double price, String size, bool isCold)
    : _size = size,
      _isCold = isCold,
      super(name, price, 'Drink');

  // Getters
  String get size => _size;
  bool get isCold => _isCold;

  // Override displayItem method
  @override
  void displayItem() {
    String temperature;

    if (_isCold) {
      temperature = 'Cold';
    } else {
      temperature = 'Hot';
    }

    print(
      'Drink: $name | Size: $_size | Temperature: $temperature | Price: ₦${price.toStringAsFixed(2)}',
    );
  }
}

/// =======================
/// CLASS: Order
/// =======================
class Order {
  // Private properties
  String _customerName;
  List<MenuItem> _items = [];
  double _total = 0;

  // Constructor
  Order(this._customerName);

  // Getters
  String get customerName => _customerName;
  List<MenuItem> get items => _items;
  double get total => _total;

  /// Add item to order
  void addItem(MenuItem item) {
    _items.add(item);
    _total += item.price;

    print('${item.name} added successfully!');
  }

  /// Remove item from order
  void removeItem(String name) {
    bool found = false;

    for (int i = 0; i < _items.length; i++) {
      if (_items[i].name.toLowerCase() == name.toLowerCase()) {
        _total -= _items[i].price;

        print('${_items[i].name} removed successfully!');

        _items.removeAt(i);

        found = true;
        break;
      }
    }

    if (!found) {
      print('Item not found in order!');
    }
  }

  /// Print final bill
  void printBill() {
    print('\n========== FINAL BILL ==========');
    print('Customer Name: $_customerName');
    print('--------------------------------');

    if (_items.isEmpty) {
      print('No items in the order.');
    } else {
      for (MenuItem item in _items) {
        item.displayItem();
      }

      print('--------------------------------');
      print('Total Amount: ₦${_total.toStringAsFixed(2)}');
    }

    print('================================\n');

    // Reset order for next customer
    _items.clear();
    _total = 0;

    print('Order has been reset for next customer.\n');
  }
}

/// =======================
/// MAIN FUNCTION
/// =======================
void main() {
  // Preset menu items
  Food poundedYam = Food('Pounded Yam', 3500, 'large');
  Food amala = Food('Amala', 2500, 'medium');
  Food egusiSoup = Food('Egusi Soup', 3000, 'small');

  Drink malt = Drink('Malt', 800, 'large', true);
  Drink coffee = Drink('Coffee', 1200, 'medium', false);
  Drink smoothie = Drink('Smoothie', 1500, 'large', true);

  // Create order object
  Order order = Order('Henry');

  bool isRunning = true;

  // Main menu loop
  while (isRunning) {
    print('\n====== RESTAURANT ORDER SYSTEM ======');
    print('1. View Menu');
    print('2. Add Item to Order');
    print('3. Remove Item from Order');
    print('4. Print Bill');
    print('5. Exit');
    print('=====================================');

    stdout.write('Enter your choice: ');
    String? choice = stdin.readLineSync();

    /// VIEW MENU
    if (choice == '1') {
      print('\n========== MENU ==========');

      print('\n1.');
      poundedYam.displayItem();

      print('\n2.');
      amala.displayItem();

      print('\n3.');
      egusiSoup.displayItem();

      print('\n4.');
      malt.displayItem();

      print('\n5.');
      coffee.displayItem();

      print('\n6.');
      smoothie.displayItem();
    }
    /// ADD ITEM
    else if (choice == '2') {
      print('\nSelect item number to add:');

      print('1. Pounded Yam');
      print('2. Amala');
      print('3. Egusi Soup');
      print('4. Malt');
      print('5. Coffee');
      print('6. Smoothie');

      stdout.write('Enter item number: ');
      String? itemChoice = stdin.readLineSync();

      if (itemChoice == '1') {
        order.addItem(poundedYam);
      } else if (itemChoice == '2') {
        order.addItem(amala);
      } else if (itemChoice == '3') {
        order.addItem(egusiSoup);
      } else if (itemChoice == '4') {
        order.addItem(malt);
      } else if (itemChoice == '5') {
        order.addItem(coffee);
      } else if (itemChoice == '6') {
        order.addItem(smoothie);
      } else {
        print('Invalid item selection!');
      }
    }
    /// REMOVE ITEM
    else if (choice == '3') {
      stdout.write('Enter item name to remove: ');
      String? itemName = stdin.readLineSync();

      if (itemName != null && itemName.isNotEmpty) {
        order.removeItem(itemName);
      } else {
        print('Invalid item name!');
      }
    }
    /// PRINT BILL
    else if (choice == '4') {
      order.printBill();
    }
    /// EXIT
    else if (choice == '5') {
      print('Exiting program...');
      isRunning = false;
    }
    /// INVALID OPTION
    else {
      print('Invalid choice! Please try again.');
    }
  }
}
