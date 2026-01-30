import 'package:intl/intl.dart';

class Contact {
  String name;
  String phone;

  Contact(this.name, this.phone);

  String display() {
    return "$name • $phone";
  }
}

class PersonalContact extends Contact {
  DateTime? birthDate;

  PersonalContact(String name, String phone, [this.birthDate]) : super(name, phone);

  @override
  String display() {
    String dobText = birthDate != null 
        ? " • DOB: ${DateFormat('yyyy-MM-dd').format(birthDate!)}" 
        : "";
    return "[Personal] $name • $phone$dobText";
  }
}

class BusinessContact extends Contact {
  String company;

  BusinessContact(String name, String phone, this.company) : super(name, phone);

  @override
  String display() {
    return "[Business] $name • $phone • $company";
  }
}

void main() {
  Contact contact;
  
  // a. Objek Contact biasa
  contact = Contact("Andi", "081234567890");
  print(contact.display());
  
  // b. Objek PersonalContact dengan birthDate
  contact = PersonalContact("Budi", "08111111111", DateTime(2000, 5, 10));
  print(contact.display());
  
  // c. Objek BusinessContact dengan company
  contact = BusinessContact("Citra", "089876543210", "PT Sinar Jaya");
  print(contact.display());
}
