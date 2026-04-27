// 1
class Mug {
  double capacity;
  double currentVolume;

  Mug(this.capacity, {this.currentVolume = 0.0})
      : assert(capacity > 0, 'Объем кружки должен быть положительным');

  bool fill(double amount) {
    if (currentVolume + amount > capacity) return false;
    currentVolume += amount;
    return true;
  }

  double drink(double amount) {
    final actual = amount > currentVolume ? currentVolume : amount;
    currentVolume -= actual;
    return actual;
  }
}

class Person {
  String name;
  Person(this.name);

  void drinkFrom(Mug mug, double amount) {
    final taken = mug.drink(amount);
    print('$name выпил ${taken.toStringAsFixed(1)} мл из кружки.');
  }
}

// 2
class Wardrobe {
  Map _components = {};

  void putItem(String component, String item) {
    if (!_components.containsKey(component)) {
      _components[component] = [];
    }
    (_components[component] as List).add(item);
  }

  String? getItem(String component, String item) {
    final items = _components[component] as List?;
    if (items != null && items.remove(item)) return item;
    return null;
  }
}

// 3
enum Side {left, right}

class Plate {
  double weight;
  Plate(this.weight);
}

class Barbell {
  double maxLoad;
  List _leftPlates = [];
  List _rightPlates = [];

  Barbell(this.maxLoad);

  double get currentLoad {
    double sum = 0.0;
    for (final p in _leftPlates) sum += (p as Plate).weight;
    for (final p in _rightPlates) sum += (p as Plate).weight;
    return sum;
  }

  bool addPlate(Plate plate, Side side) {
    if (currentLoad + plate.weight > maxLoad) return false;
    if (side == Side.left) {
      _leftPlates.add(plate);
    } else {
      _rightPlates.add(plate);
    }
    return true;
  }

  bool removePlate(Plate plate, Side side) {
    if (side == Side.left) {
      return _leftPlates.remove(plate);
    } else {
      return _rightPlates.remove(plate);
    }
  }
}

// 4
class CurrencyConverter {
  Map _rates = {};

  CurrencyConverter(Map rates) {
    _rates = rates;
  }

  double convert(double amount, String from, String to) {
    if (from == to) return amount;
    final fromMap = _rates[from] as Map?;
    if (fromMap == null) throw UnsupportedError('Влюта $from не найдена');

    final rate = fromMap[to] as double?;
    if (rate == null) throw UnsupportedError('Нет курса $from -> $to');

    return amount * rate;
  }
}

// 5
class Garage {
  List _parked = [];

  void park(Object item) => _parked.add(item);

  Object? leave(Object item) {
    if (_parked.remove(item)) return item;
    return null;
  }

  List get parkedItems => List.unmodifiable(_parked);
}

// 6
class CalcNum {
  double value;
  CalcNum(this.value);

  CalcNum operator +(CalcNum other) => CalcNum(value + other.value);
  CalcNum operator -(CalcNum other) => CalcNum(value - other.value);
  CalcNum operator *(CalcNum other) => CalcNum(value * other.value);
  CalcNum operator /(CalcNum other) => CalcNum(value / other.value);
  CalcNum operator ~/(CalcNum other) => CalcNum((value ~/ other.value).toDouble());
  CalcNum operator %(CalcNum other) => CalcNum(value % other.value);

  @override
  String toString() => 'CalcNum(${value.toStringAsFixed(2)})';
}

// 7
enum CarState {stop, driving, turning}

class Car {
  CarState _state = CarState.stop;

  void start() {
    if (_state == CarState.stop) {
      _state = CarState.driving;
      print('Двигатель запущен, движение начато.');
    } else {
      print('Машина уже в движении.');
    }
  }

  void turn() {
    if (_state == CarState.driving) {
      _state = CarState.turning;
      print('Поворот.');
    } else {
      print('Сначала начните движение.');
    }
  }

  void stop() {
    _state = CarState.stop;
    print('Автомобиль остановлен.');
  } 

  String get status => _state.name.toUpperCase();
}

// 8
abstract class GeometricShape {
  double get area;
  String get shapeName;
}

class Circle extends GeometricShape {
  final double radius;
  Circle(this.radius);
  @override double get area => 3.14159 * radius * radius;
  @override String get shapeName => 'Circle';
}

class Rectangle extends GeometricShape {
  final double width, height;
  Rectangle(this.width, this.height);
  @override double get area => width * height;
  @override String get shapeName => 'Rectangle';
}

class Triangle extends GeometricShape {
  final double base, height;
  Triangle(this.base, this.height);
  @override double get area => 0.5 * base * height;
  @override String get shapeName => 'Triangle';
}

// 9
enum NumSystem { decimal, hexadecimal, octal }

class NumSystemConverter {
  static String convert(String number, NumSystem from, NumSystem to) {
    final int value;
    switch (from) {
      case NumSystem.decimal: value = int.parse(number); break;
      case NumSystem.hexadecimal: value = int.parse(number, radix: 16); break;
      case NumSystem.octal: value = int.parse(number, radix: 8); break;
    }

    switch (to) {
      case NumSystem.decimal: return value.toString();
      case NumSystem.hexadecimal: return value.toRadixString(16).toUpperCase();
      case NumSystem.octal: return value.toRadixString(8);
    }
  }
}

// 10
class ShapeCollection {
  List _shapes = [];

  void add(GeometricShape shape) => _shapes.add(shape);

  GeometricShape? getMaxAreaShape() {
    if (_shapes.isEmpty) return null;
    GeometricShape max = _shapes.first;
    for (int i = 1; i < _shapes.length; i++) {
      final current = _shapes[i];
      if (current.area > max.area) max = current;
    }
    return max;
  }
}

// 11
abstract class Tableware {
  final String name;
  Tableware(this.name);
}

class Fork extends Tableware { Fork() : super('Вилка'); }
class Spoon extends Tableware { Spoon() : super('Ложка'); }
class Knife extends Tableware { Knife() : super('Нож'); }

class Table {
  List _items = [];

  void place(Tableware item) => _items.add(item);
  
  bool remove(Tableware item) => _items.remove(item);

  List get itemsOnTable => List.unmodifiable(_items);
}

// main
void main() {
  print('1. Кружка и Человек');
  final mug = Mug(300, currentVolume: 200);
  final person = Person('Алексей');
  person.drinkFrom(mug, 500);
  print('Осталось в кружке: ${mug.currentVolume} мл\n');

  print('2. Шкаф');
  final wardrobe = Wardrobe();
  wardrobe.putItem('Полка 1', 'Куртка');
  wardrobe.putItem('Полка 2', 'Брюки');
  print('Взял: ${wardrobe.getItem('Полка 1', 'Куртка')}');
  print('Взял: ${wardrobe.getItem('Полка 1', 'Носки') ?? 'Не найдено'}\n');

  print('3. Гриф и Блины');
  final barbell = Barbell(100.0);
  final p20 = Plate(20.0);
  barbell.addPlate(p20, Side.left);
  barbell.addPlate(Plate(30.0), Side.right);
  print('Текущий вес: ${barbell.currentLoad} кг');
  print('Добавить 60 кг? ${barbell.addPlate(Plate(60.0), Side.left) ? 'Да' : 'Нет (превышен лимит)'}\n');

  print('4. Конвертация валют');
  final converter = CurrencyConverter({
    'USD': {'EUR': 0.85, 'RUB': 92.5},
    'EUR': {'USD': 1.18},
  });
  print('100 USD = ${converter.convert(100, 'USD', 'EUR')} EUR\n');

  print('5. Гараж');
  final garage = Garage();
  garage.park('Toyota Camry');
  garage.park(42);
  garage.park(Mug(100));
  print('В гараже: ${garage.parkedItems}');
  print('Выехал: ${garage.leave('Toyota Camry')}\n');

  print('6. Арифметические операции');
  final a = CalcNum(10);
  final b = CalcNum(3);
  print('$a + $b = ${a + b}');
  print('$a / $b = ${a / b}');
  print('$a ~/ $b = ${a ~/ b}\n');

  print('7. Автомобиль');
  final myCar = Car();
  myCar.start();
  myCar.turn();
  print('Состояние: ${myCar.status}');
  myCar.stop();
  print('Состояние: ${myCar.status}\n');

  print('8. Геометрические фигуры');
  final shapes = [Circle(5), Rectangle(4, 6), Triangle(3, 8)];
  shapes.forEach((s) => print('${s.shapeName}: площадь = ${s.area.toStringAsFixed(2)}'));

  print('\n9. Системы счисления');
  print('Hex FF -> Dec: ${NumSystemConverter.convert('FF', NumSystem.hexadecimal, NumSystem.decimal)}');
  print('Oct 77 -> Hex: ${NumSystemConverter.convert('77', NumSystem.octal, NumSystem.hexadecimal)}\n');

  print('10. Максимальная площадь');
  final collection = ShapeCollection();
  collection.add(Circle(2));
  collection.add(Rectangle(10, 5));
  collection.add(Triangle(10, 4));
  final maxShape = collection.getMaxAreaShape();
  print('Макс. площадь: ${maxShape?.shapeName} (${maxShape?.area.toStringAsFixed(2)})\n');

  print('11. Стол и приборы');
  final table = Table();
  table.place(Fork());
  table.place(Spoon());
  table.place(Knife());
  print('На столе: ${table.itemsOnTable.map((e) => (e as Tableware).name).join(', ')}');
  table.remove(Spoon());
  print('Убрали ложку. Осталось: ${table.itemsOnTable.map((e) => (e as Tableware).name).join(', ')}');

}