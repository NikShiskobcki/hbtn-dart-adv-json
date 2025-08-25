import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'main.g.dart';

@JsonSerializable()
class User {
  int id;
  String name;
  String email;

  User({required this.id, required this.name, required this.email});

  // Task 0
 /* factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }

  //task 1
  Map<String, dynamic> toJson(){
    return{
      'id':id,
      'name':name,
      'email':email
    };
  }*/

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}

//task 2
List<User> parseUsers(String jsonStr){
  List<dynamic> jsonList = jsonDecode(jsonStr);
  List<User> users = jsonList.map((json) => User.fromJson(json)).toList();
  return users; 
}

//task 3
@JsonSerializable()
class Customer{
  int id;
  String name;

  Customer({required this.id, required this.name});
/*
  factory Customer.fromJson(Map<String, dynamic> json){
    return Customer(
      id: json['id'],
      name: json['name'],
    );
  }
  Map<String, dynamic> toJson(){
    return{
      'id':id,
      'name':name,
    };
  }*/
  factory Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);
  Map<String, dynamic> toJson() => _$CustomerToJson(this);
}

@JsonSerializable()
class Order{
  int orderId;
  Customer customer;
  double total;

  Order({required this.orderId, required this.customer, required this.total});
/*
  factory Order.fromJson(Map<String, dynamic> json){
    return Order(
      orderId: json['orderId'],
      customer: Customer.fromJson(json['customer']),
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'orderId':orderId,
      'customer':customer.toJson(),
      'total':total,
    };
  }*/
  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
  Map<String, dynamic> toJson() => _$OrderToJson(this);
}





void main(){
  String jsonStringT0 = '{"id": 1, "name": "Alice", "email": "alice@example.com"}';

  Map<String, dynamic> userMap = jsonDecode(jsonStringT0);
  User user = User.fromJson(userMap);

  print('Task 0 \nID: ${user.id}, Name: ${user.name}, Email: ${user.email}');

  Map<String, dynamic> jsonMap = user.toJson();
  print('Task 1');
  print(jsonMap);

  print('Task 2');
  String jsonArrayString = '''
  [
    {"id": 1, "name": "Alice", "email": "alice@example.com"},
    {"id": 2, "name": "Bob", "email": "bob@example.com"},
    {"id": 3, "name": "Charlie", "email": "charlie@example.com"}
  ]
  ''';

  List<User> users = parseUsers(jsonArrayString);

  for (var user in users) {
    print('ID: ${user.id}, Name: ${user.name}, Email: ${user.email}');
  }

  print('Task 3');
   String jsonStringT3 = '''
  {
    "orderId": 101,
    "customer": {
      "id": 5,
      "name": "Bob"
    },
    "total": 99.99
  }
  ''';
    // Deserialize JSON to Order object
  final orderMap = jsonDecode(jsonStringT3);
  Order order = Order.fromJson(orderMap);

  print('Order ID: ${order.orderId}');
  print('Customer ID: ${order.customer.id}');
  print('Customer Name: ${order.customer.name}');
  print('Total: \$${order.total}');

  // Serialize Order object back to JSON
  Map<String, dynamic> orderToJson = order.toJson();
  print('Serialized JSON: ${jsonEncode(orderToJson)}');

}