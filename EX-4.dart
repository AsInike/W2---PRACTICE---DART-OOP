enum orderType{ delivered,pickedUp}

class Items{
  int id;
  String name;
  double price;
  Items(this.id, this.name, this.price);
}
var menu = [
  Items(1, 'Monitor', 50.99),
  Items(2, 'Mouse', 20.99),
  Items(3, 'Keyboard', 48.99),
  Items(4, 'Ipad', 1000.99),
  Items(5, 'Iphone 17 pro max 200T', 4159.99),
];

class Customer{
  int id;
  String name;
  String phone;
  int _orderCounter = 0;
  List<Order> orders = [];  
  Customer(this.id, this.name, this.phone);

  int nextOrderId() => ++_orderCounter;

  String get contactInfo {
    return 'Name: $name, Phone: $phone';
  }   
  double get totalSpent {
    return orders.fold<double>(0.0, (double sum, Order order) => sum + order.totalPrice); //If orders = [A, B, C], it computes: (((0.0 + A.totalPrice) + B.totalPrice) + C.totalPrice)
  }
  int get numberOfOrders {
    return orders.length;
  }

  void printSummary() {
    print('\nName: $name \nTotal Orders: ${numberOfOrders}, Total Spent: \$${totalSpent.toStringAsFixed(2)}');
    for (var order in orders) {
      print('\n' + order.summary());
    }
  }
} 
class Order{
  int id;
  List<Items> items;
  orderType type;
  Customer customer;

  Order(this.id, this.items, this.type, {required this.customer}) {
    customer.orders.add(this);
  }

  Order._pickedUpInternal(this.id, this.items, {required this.customer}) : type = orderType.pickedUp {
    customer.orders.add(this);
  }

  Order._deliveredInternal(this.id, this.items, {required this.customer}) : type = orderType.delivered {
    customer.orders.add(this);
  }

  factory Order.pickedUp(Customer customer, List<Items> items) {
    return Order._pickedUpInternal(customer.nextOrderId(), items, customer: customer);
  }

  factory Order.delivered(Customer customer, List<Items> items) {
    return Order._deliveredInternal(customer.nextOrderId(), items, customer: customer);
  }

  double get totalPrice {
    return items.fold<double>(0.0, (double sum, Items item) => sum + item.price);
  }
  String get orderStatus {
    return type == orderType.delivered ? 'Delivered' : 'Picked Up';
  }

  String summary() {
    return 'Order $id \nTotal Price: \$${totalPrice.toStringAsFixed(2)} \nType of delivery : ${orderStatus}';
  }
}
void main() {
  Customer customer1 = Customer(1, 'Alice', '123-456-7890');
  Order.delivered(customer1, [menu[0], menu[1]]); 
  Order.pickedUp(customer1, [menu[2]]); 
  Order.pickedUp(customer1, [menu[3], menu[4]]); 
  Order.delivered(customer1, [menu[4]]); 

  customer1.printSummary();

  Customer customer2 = Customer(2, 'Bob', '987-654-3210');  
  Order.delivered(customer2, [menu[1], menu[2], menu[3]]);
  customer2.printSummary();
}