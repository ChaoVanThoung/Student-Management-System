import 'dart:io';

void main() {
  while (true) {
    print('');
    print("==========================");
    print("Student MS Type Of Storage");
    print("==========================");
    print("1. List");
    print("2. Set");
    print("3. Map");
    print("0. Exit");
    stdout.write("Select Your Option: ");
    String? option = stdin.readLineSync();

    switch (option) {
      case '1':
        studnetMenu_list();
        break;
      case '2':
        studnetMenu_Set();
        break;
        case '3':
        studentMenu_Map();
        break;
        case '0':
        print("Exitomg...");
        return;
        default: print("Invalid optional");
    }
  }
}

// List Implementation

List<String> studentList = [];

void studnetMenu_list() {
  while (true) {
    print('');
    print("--------------------------");
    print("Student MS [Storage: List]");
    print("--------------------------");
    print("1. Display all students");
    print("2. Add new student");
    print("3. Update an existing student");
    print("4. Delete student");
    print("5. Back");

    stdout.write("Select your option: ");
    String? input = stdin.readLineSync();

    switch (input) {
      case '1':
        displayList();
        break;
      case '2':
        addList();
        break;
      case '3':
        updateList();
        break;
      case '4':
        deleteFromList();
        break;
      case '5':
        return;
      default:
        print("Invalid option");
    }
  }
}

void displayList() {
  print("===== Display All Students =====");
  if (studentList.isEmpty) {
    print("No students found!");
  } else {
    for (int i = 0; i < studentList.length; i++) {
      print("${i + 1}. ${studentList[i]}");
    }
  }
}

void addList() {
  stdout.write("Enter new student name: ");
  String? name = stdin.readLineSync();
  if (name != null && name.isNotEmpty) {
    studentList.add(name);
    print("Add new student successfully!");
  }
}

void updateList() {
  displayList();

  stdout.write("Enter student number to update: ");
  String? input = stdin.readLineSync();

  int? index = int.tryParse(input ?? '');

  if (index == null) {
    print("Please enter a valid NUMBER!");
    return;
  }

  index = index - 1;

  if (index >= 0 && index < studentList.length) {
    stdout.write("Enter new name: ");
    String? newName = stdin.readLineSync();

    if (newName == null || newName.isEmpty) {
      print("Name cannot be empty!");
      return;
    }

    studentList[index] = newName;
    print("Student updated successfully!");
  } else {
    print("Invalid student number!");
  }
}

void deleteFromList() {
  displayList();
  stdout.write("Enter student number to delete: ");
  int index = int.parse(stdin.readLineSync()!) - 1;

  if (index >= 0 && index < studentList.length) {
    studentList.removeAt(index);
    print("Student Delete Successfullyy");
  } else {
    print("Invalid student number");
  }
}

// Set Implementation
Set<String> studentSet = {};

void studnetMenu_Set() {
  while (true) {
    print('');
    print("Student Management System [Storage: Set]");
    print("1. Display all students");
    print("2. Add new student");
    print("3. Update an existing student");
    print("4. Delete student");
    print("5. Back");

    stdout.write("Select your option: ");
    String? input = stdin.readLineSync();

    switch (input) {
      case '1':
        displaySet();
        break;
      case '2':
        addSet();
        break;
      case '3':
        updateSet();
        break;
      case '4':
        deleteFormSet();
        break;
      case '5':
        return;
      default:
        print("invalid option!");
    }
  }
}

void displaySet() {
  print("===== Display All Students =====");
  if (studentSet.isEmpty) {
    print("No stunts found!");
  } else {
    int i = 1;
    for (var s in studentSet) {
      print("${i++}. $s");
    }
  }
}

void addSet() {
  stdout.write("Enter new student name: ");
  String? name = stdin.readLineSync();
  if (name != null && name.isNotEmpty) {
    studentSet.add(name);
    print("Student add successfully!");
  }
}

void updateSet() {
  displaySet();
  stdout.write("Enter old name: ");
  String oldName = stdin.readLineSync()!;

  if (studentSet.contains(oldName)) {
    stdout.write("Enter new name: ");
    String newName = stdin.readLineSync()!;
    studentSet.remove(oldName);
    studentSet.add(newName);
  } else {
    print("Student name not found");
  }
}

void deleteFormSet() {
  displaySet();
  stdout.write("Enter name to delete: ");
  String name = stdin.readLineSync()!;
  if (studentSet.remove(name)) {
    print("Student Delete successfully!");
  } else {
    print("Student not found");
  }
}

// Map Implementaion
Map<int, String> studentMap = {};
int nextId = 1;

void studentMenu_Map() {
  while (true) {
    print('');
    print("Student Management System [Storage: Map]");
    print("1. Display all students");
    print("2. Add new student");
    print("3. Update an existing student");
    print("4. Delete student");
    print("5. Back");

    stdout.write("Select your option: ");
    String? input = stdin.readLineSync();

    switch(input){
      case '1':
      displayMap();
      break;
      case '2':
      addMap();
      break;
      case '3':
      updateMap();
      break;
      case '4':
      deleteFormMap();
      break;
      case '5':
      return;
      default : print("Invalid Option");
    }
  }
}

void displayMap() {
  print("\n===== Display All Students =====");
  if (studentMap.isEmpty) {
    print("No student found");
  } else {
    studentMap.forEach((key, value) => print("$key: $value"));
  }
}

void addMap() {
  stdout.write("Enter student name: ");
  String? name = stdin.readLineSync();

  if (name != null && name.isNotEmpty) {
    studentMap[nextId] = name;
    print("Student add successfully!");
    nextId++;
  }
}

void updateMap() {
  displayMap();
  stdout.write("Enter ID to update: ");
  int id = int.parse(stdin.readLineSync()!);

  if (studentMap.containsKey(id)) {
    stdout.write("Enter new name: ");
    studentMap[id] = stdin.readLineSync()!;
    print("Student update successfully!");
  } else {
    print("Id not found");
  }
}

void deleteFormMap(){
  displayMap();
  stdout.write("Emter ID to delete: ");
  int id = int.parse(stdin.readLineSync()!);

  if(studentMap.remove(id) != null){
    print("Student delete successfully!");
  } else {
    print("ID not found");
  }
}
