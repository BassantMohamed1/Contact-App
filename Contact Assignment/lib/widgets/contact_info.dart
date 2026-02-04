import 'dart:io';

class ContactInfo {
  final String name;
  final String email;
  final String phone;
  final File? image;

  ContactInfo({required this.name, required this.email, required this.phone, this.image});
}