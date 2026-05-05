//1
class Kruzhka {
  int water;
  Kruzhka(this.water);
}

class Chelovek {
  String name;
  Chelovek(this.name);

  void drink(Kruzhka kruzhka) {
    if (kruzhka.water > 0) {
      print("$name выпил воду из кружки");
      kruzhka.water = 0;
    } else {
      print("Кружка пустая");
    }
  }
}

//2
class Shkaf {
  List<String> things = [];
  void put(String thing) {
    things.add(thing);
    print("Положили в шкаф: $thing");
  }

  void take(String thing) {
    things.remove(thing);
    print("Забрали из шкафа: $thing");
  }
}

//3
class Blin {
  int weight;
  Blin(this.weight);
}

class Shtanga {
  int maxWeight;
  List<Blin> bliny = [];
  Shtanga(this.maxWeight);

  int currentWeight() {
    int sum = 0;
    for (var blin in bliny) {
      sum += blin.weight;
    }
    return sum;
  }

  void addBlin(Blin blin) {
    if (currentWeight() + blin.weight <= maxWeight) {
      bliny.add(blin);
      print("Блин добавлен: ${blin.weight} кг");
    } else {
      print("Нельзя добавить блин");
    }
  }
}

//4
class DenezhnyyKonverter {
  double dollarToRuble(double dollars) {
    return dollars * 90;
  }

  double rubleToDollar(double rubles) {
    return rubles / 90;
  }
}


//5
class Garazh<T> {
  List<T> items = [];

  void add(T item) {
    items.add(item);
    print("Добавлено в гараж: $item");
  }

  void remove(T item) {
    items.remove(item);
    print("Удалено из гаража: $item");
  }
}


//6
class MoyoChislo {
  int value;
  MoyoChislo(this.value);

  MoyoChislo operator +(MoyoChislo other) {
    return MoyoChislo(value + other.value);
  }

  MoyoChislo operator -(MoyoChislo other) {
    return MoyoChislo(value - other.value);
  }

  MoyoChislo operator *(MoyoChislo other) {
    return MoyoChislo(value * other.value);
  }

  MoyoChislo operator /(MoyoChislo other) {
    return MoyoChislo(value ~/ other.value);
  }

  @override
  String toString() {
    return "$value";
  }
}

//7
enum SostoyanieMashiny {
  stop,
  drive,
  turn,
}

class Mashina {
  SostoyanieMashiny state = SostoyanieMashiny.stop;

  void drive() {
    state = SostoyanieMashiny.drive;
    print("Машина едет");
  }

  void stop() {
    state = SostoyanieMashiny.stop;
    print("Машина остановилась");
  }

  void turn() {
    state = SostoyanieMashiny.turn;
    print("Машина повернула");
  }
}

//8
abstract class Figura {
  double area();
}

class PryamougolnayaFigura extends Figura {
  double a;
  double b;
  PryamougolnayaFigura(this.a, this.b);

  @override
  double area() {
    return a * b;
  }
}

class TreugolnayaFigura extends Figura {
  double a;
  double h;
  TreugolnayaFigura(this.a, this.h);

  @override
  double area() {
    return a * h / 2;
  }
}

class KruglayaFigura extends Figura {
  double r;
  KruglayaFigura(this.r);

  @override
  double area() {
    return 3.14 * r * r;
  }
}


//9
class KonverterChisel {
  String convert(String number, int from, int to) {
    int decimal = int.parse(number, radix: from);
    return decimal.toRadixString(to);
  }
}

//10
class SpisokFigur {
  List<Figura> figury = [];

  void add(Figura figura) {
    figury.add(figura);
  }

  Figura maxAreaFigura() {
    Figura max = figury[0];
    for (var figura in figury) {
      if (figura.area() > max.area()) {
        max = figura;
      }
    }
    return max;
  }
}

//11
class StolovyyPribor {
  String name;
  StolovyyPribor(this.name);

  @override
  String toString() {
    return name;
  }
}

class Lozhka extends StolovyyPribor {
  Lozhka() : super("Ложка");
}

class Vilka extends StolovyyPribor {
  Vilka() : super("Вилка");
}

class Nozh extends StolovyyPribor {
  Nozh() : super("Нож");
}

class Stol {
  List<StolovyyPribor> items = [];

  void put(StolovyyPribor item) {
    items.add(item);
    print("Положили на стол: $item");
  }

  void take(StolovyyPribor item) {
    items.remove(item);
    print("Убрали со стола: $item");
  }
}

void main() {
  Kruzhka kruzhka = Kruzhka(300);
  Chelovek chelovek = Chelovek("Сашка");
  chelovek.drink(kruzhka);

  Shkaf shkaf = Shkaf();
  shkaf.put("Майка");
  shkaf.put("Джинсы");
  shkaf.take("Майка");

  Shtanga shtanga = Shtanga(60);
  shtanga.addBlin(Blin(30));
  shtanga.addBlin(Blin(20));
  print("Вес на грифе: ${shtanga.currentWeight()} кг");

  DenezhnyyKonverter konverter = DenezhnyyKonverter();
  print("100 долларов = ${konverter.dollarToRuble(100)} рублей");

  Garazh<String> garazh = Garazh<String>();
  garazh.add("Гелик");
  garazh.add("Порш");
  garazh.remove("Гелик");

  MoyoChislo a = MoyoChislo(15);
  MoyoChislo b = MoyoChislo(10);

  print(a + b);
  print(a - b);
  print(a * b);
  print(a / b);

  Mashina mashina = Mashina();
  mashina.drive();
  mashina.turn();
  mashina.stop();

  PryamougolnayaFigura pryamougolnik = PryamougolnayaFigura(5, 4);
  TreugolnayaFigura treugolnik = TreugolnayaFigura(6, 3);
  KruglayaFigura krug = KruglayaFigura(3);

  print("Площадь прямоугольника: ${pryamougolnik.area()}");
  print("Площадь треугольника: ${treugolnik.area()}");
  print("Площадь круга: ${krug.area()}");

  KonverterChisel konverterChisel = KonverterChisel();
  print(konverterChisel.convert("10", 10, 16));
  print(konverterChisel.convert("A", 16, 10));

  SpisokFigur spisok = SpisokFigur();
  spisok.add(pryamougolnik);
  spisok.add(treugolnik);
  spisok.add(krug);

  Figura maxFigura = spisok.maxAreaFigura();
  print("Максимальная площадь: ${maxFigura.area()}");

  Stol stol = Stol();
  Lozhka lozhka = Lozhka();
  Vilka vilka = Vilka();
  Nozh nozh = Nozh();

  stol.put(lozhka);
  stol.put(vilka);
  stol.put(nozh);
  stol.take(vilka);
}