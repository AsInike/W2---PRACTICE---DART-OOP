enum Skill { FLUTTER, DART, OTHER }

class Address{
  String street;
  String city;
  String zipCode;

  Address(this.street, this.city, this.zipCode);

  @override
  String toString() {
    return '$street, $city, $zipCode';
  }
}
class Employee {
  String _name;
  double _baseSalary;
  List<String> _skills = [];
  int _yearOfExperience;

  Employee(this._name, this._baseSalary, this._yearOfExperience);

  Employee.Flutter(this._name, this._baseSalary, this._yearOfExperience) {
    _skills.add('FLUTTER');
  }
  Employee.Dart(this._name, this._baseSalary, this._yearOfExperience) {
    _skills.add('DART');
  } 

  String get name => _name;
  double get baseSalary => _baseSalary;   
  int get yearOfExperience => _yearOfExperience;
  List<String> get skills => _skills;

  void printDetails() {
    print('Employee: $_name, Base Salary: \$${_baseSalary}, Skills: ${_skills.join(", ")}, Experience: $_yearOfExperience years');
  }
  double calculateSalary() {
    int bonusEXP = _yearOfExperience * 2000;
    if(_skills.contains('FLUTTER')) {
      return _baseSalary + bonusEXP + 5000;
    } else if(_skills.contains('DART')) {
      return _baseSalary + bonusEXP + 3000;
    } else {
      return _baseSalary + bonusEXP + 1000;
    }
  }
}

void main() {
  var emp1 = Employee('Sokea', 40000, 5);
  emp1.printDetails();
  print('Total salary of ${emp1.name} is \$${emp1.calculateSalary()}');
  var emp2 = Employee('Ronan', 45000, 3);
  emp2.printDetails();
  var emp3 = Employee.Flutter('Alice', 50000, 4);
  emp3.printDetails();
  print("Total salary of ${emp3.name} is \$${emp3.calculateSalary()}");
}