import 'dart:io';

/// ===============================
/// MAIN FUNCTION
/// ===============================
Future<void> main() async {

  // =====================================================
  // 1️⃣ ASYNC & AWAIT
  // =====================================================
  // await getName();
  // await getScore("10");

  // =====================================================
  // 2️⃣ SINGLETON PATTERN
  // =====================================================
  ApiUtil api = ApiUtil.instance;
  // await api.openServer();

  // =====================================================
  // 3️⃣ ENCAPSULATION & STATIC MEMBERS
  // =====================================================
  BankAccount accountA = BankAccount();
  accountA.deposit = 1000;
  accountA.withdraw = 200;
  accountA.deposit = 200;

  print("Account A Balance = ${accountA.balance}");

  BankAccount accountB = BankAccount();
  accountB.deposit = 300;
  accountB.withdraw = 50;

  print("Account B Balance = ${accountB.balance}");
  print("Account A Balance = ${accountA.balance}");

  // =====================================================
  // 4️⃣ FINAL & CONST
  // =====================================================
  const String baseUrl = "www.google.com";
  final String userName = "";

  print(baseUrl);
  print(userName);

  // =====================================================
  // 5️⃣ MIXIN
  // =====================================================
  Doing student = Doing(name: "Ahmed");
  student.calculate(10, 8);
  student.signOut();

  // =====================================================
  // 6️⃣ EXTENSION
  // =====================================================
  "Mona".printHello();

  // =====================================================
  // 7️⃣ ABSTRACTION & POLYMORPHISM
  // =====================================================
  Contract user1 = User("Mohamed", "666");
  Contract user2 = NewUser("Ali", "777");

  button(user1);
  button(user2);
}

/// ===============================
/// ASYNC FUNCTIONS
/// ===============================
Future<String> getName() async {
  await Future.delayed(const Duration(seconds: 2));
  print("getName executed");
  return "Mohammed";
}

Future<double> getScore(String id) async {
  await Future.delayed(const Duration(seconds: 2));
  print("Score: 4.2");
  return 4.2;
}

/// ===============================
/// ABSTRACTION (INTERFACE)
/// ===============================
abstract class Contract {
  String name;
  String id;

  Contract(this.name, this.id);

  void getUserInfo();
}

void button(Contract user) {
  user.getUserInfo();
}

/// ===============================
/// POLYMORPHISM IMPLEMENTATIONS
/// ===============================
class User extends Contract {
  User(super.name, super.id);

  @override
  void getUserInfo() {
    print("User Name: $name");
    print("User ID: $id");
  }
}

class NewUser extends Contract {
  NewUser(super.name, super.id);

  @override
  void getUserInfo() {
    print("New User -> $name : $id");
  }
}

/// ===============================
/// SINGLETON CLASS
/// ===============================
class ApiUtil {
  ApiUtil._internal();

  static final ApiUtil instance = ApiUtil._internal();

  String baseUrl = "https://www.google.com";

  Future<void> openServer() async {
    print("Server opening...");
  }
}

/// ===============================
/// ENCAPSULATION & STATIC MEMBER
/// ===============================
class BankAccount {
  static double _balance = 0;

  set deposit(double amount) {
    _balance += amount;
  }

  set withdraw(double amount) {
    _balance -= amount;
  }

  double get balance => _balance;
}

/// ===============================
/// MIXIN
/// ===============================
mixin Other {
  void calculate(int a, int b) {
    print("Result = ${a + b}");
  }

  void signOut() {
    print("Signing out...");
  }
}

/// ===============================
/// BASE CLASS
/// ===============================
class A {
  final String name;

  A({required this.name});

  void sayHello() {
    print("Hello NTI Student $name");
  }
}

/// ===============================
/// MIXIN USAGE
/// ===============================
class Doing extends A with Other {
  Doing({required super.name});
}

/// ===============================
/// EXTENSION
/// ===============================
extension GreetingExtension on String {
  void printHello() {
    print("Hello, $this");
  }
}
