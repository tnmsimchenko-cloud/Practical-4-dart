void main() {
  print("Задача 1");
  var cup = Cup(200);
  var person = Person("Петя");
  person.drink(cup);

  print("\nЗадача 2");
  var closet = Closet();
  var user = User("Артем");

  user.putItem(closet, "куртка", 0);
  user.putItem(closet, "обувь", 1);
  closet.showAll();

  user.takeItem(closet, "куртка");
  closet.showAll();

  print("\nЗадача 3");
  var bar = Barbell(50);
  bar.addLeft(Plate(10));
  bar.addRight(Plate(15));
  print("Вес: ${bar.currentWeight()}");

  print("\nЗадача 4");
  var converter = CurrencyConverter();
  converter.addRate("USD", "EUR", 0.9);
  print(converter.convert("USD", "EUR", 100));

  print("\nЗадача 5");
  var car = Car();
  car.drive();
  car.turn();
  car.stop();

  print("\nЗадача 6");
  Shape r = Rectangle(2, 3);
  Shape c = Circle(2);
  print(r.area());
  print(c.area());

  print("\nЗадача 7");
  var nc = NumberConverter();
  print(nc.toBase(255, 16));
  print(nc.toDecimal("ff", 16));

  print("\nЗадача 8");
  var manager = ShapeManager();
  manager.add(Rectangle(2, 3));
  manager.add(Circle(3));
  print("Макс площадь: ${manager.maxArea()?.area()}");
}

class Cup {
  int ml;
  Cup(this.ml);

  void decrease(int amount) {
    ml -= amount;
  }
}

class Person {
  String name;
  Person(this.name);

  void drink(Cup cup) {
    if (cup.ml > 0) {
      print("$name пьёт (${cup.ml} мл)");
      cup.decrease(50);
    } else {
      print("Пусто");
    }
  }
}


class Shelf {
  List<String> items = [];
}

class Closet {
  List<Shelf> shelves = [Shelf(), Shelf()];

  void addItem(String item, int index) {
    shelves[index].items.add(item);
  }

  void removeItem(String item) {
    for (var shelf in shelves) {
      shelf.items.remove(item);
    }
  }

  void showAll() {
    for (int i = 0; i < shelves.length; i++) {
      print("Полка $i: ${shelves[i].items}");
    }
  }
}

class User {
  String name;
  User(this.name);

  void putItem(Closet c, String item, int shelf) {
    c.addItem(item, shelf);
  }

  void takeItem(Closet c, String item) {
    c.removeItem(item);
  }
}


class Plate {
  int weight;
  Plate(this.weight);
}

class Barbell {
  int maxWeight;
  List<Plate> left = [];
  List<Plate> right = [];

  Barbell(this.maxWeight);

  int currentWeight() {
    int sum = 0;
    for (var p in left) sum += p.weight;
    for (var p in right) sum += p.weight;
    return sum;
  }

  void addLeft(Plate p) {
    if (currentWeight() + p.weight <= maxWeight) {
      left.add(p);
    }
  }

  void addRight(Plate p) {
    if (currentWeight() + p.weight <= maxWeight) {
      right.add(p);
    }
  }
}


class CurrencyConverter {
  Map<String, double> rates = {};

  void addRate(String from, String to, double rate) {
    rates["$from-$to"] = rate;
  }

  double convert(String from, String to, double amount) {
    return amount * (rates["$from-$to"] ?? 0);
  }
}


enum CarState { stop, drive, turn }

class Car {
  CarState state = CarState.stop;

  void drive() => print("Едет");
  void turn() => print("Поворачивает");
  void stop() => print("Стоит");
}


abstract class Shape {
  double area();
}

class Rectangle extends Shape {
  double w, h;
  Rectangle(this.w, this.h);

  double area() => w * h;
}

class Circle extends Shape {
  double r;
  Circle(this.r);

  double area() => 3.14 * r * r;
}


class NumberConverter {
  String toBase(int number, int base) {
    return number.toRadixString(base);
  }

  int toDecimal(String number, int base) {
    return int.parse(number, radix: base);
  }
}


class ShapeManager {
  List<Shape> shapes = [];

  void add(Shape s) {
    shapes.add(s);
  }

  Shape? maxArea() {
    if (shapes.isEmpty) return null;

    Shape max = shapes[0];

    for (var s in shapes) {
      if (s.area() > max.area()) {
        max = s;
      }
    }
    return max;
  }
}
