import 'package:assignment/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'firebase_options.dart';
import 'login_screen.dart';

class EditCarScreen extends StatefulWidget {
  final DocumentSnapshot document;

  EditCarScreen({required this.document});

  @override
  _EditCarScreenState createState() => _EditCarScreenState();
}

class _EditCarScreenState extends State<EditCarScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _manufacturedYearController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _brandController.text = widget.document['Brand'];
    _modelController.text = widget.document['Model'];
    _priceController.text = widget.document['Selling Price'].toString();
    _manufacturedYearController.text = widget.document['Year of manufacture'].toString();
    _imageUrlController.text = widget.document['Image Url'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Car'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _brandController,
                decoration: InputDecoration(labelText: 'Brand'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter brand';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _modelController,
                decoration: InputDecoration(labelText: 'Model'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter model';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _priceController,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  ThousandsSeparatorInputFormatter(),
                ],
                decoration: InputDecoration(labelText: 'Price'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter price';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _manufacturedYearController,
                decoration: InputDecoration(labelText: 'Year of manufacture'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter year of manufacture';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _imageUrlController,
                decoration: InputDecoration(labelText: 'Image Url'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter image url';
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Remove commas before parsing to int
                    int price = int.parse(_priceController.text.replaceAll(',', ''));
                    int manufacturedYear = int.parse(_manufacturedYearController.text.replaceAll(',', ''));
                    
                    FirebaseFirestore.instance.collection('cars').doc(widget.document.id).update({
                      'Brand': _brandController.text,
                      'Model': _modelController.text,
                      'Selling Price': price,
                      'Year of manufacture': manufacturedYear,
                      'Image Url': _imageUrlController.text,
                    });
                    Navigator.pop(context);
                  }
                },
                child: Text('Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ThousandsSeparatorInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    int selectionIndex = newValue.selection.end;

    final text = newValue.text.replaceAll(RegExp(r'[^\d,]'), ''); // Remove non-numeric characters and commas
    final number = int.tryParse(text) ?? 0; // Parse the text to an integer
    final formattedText = number.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    ); // Format the number with thousands separators

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: selectionIndex), // Keep the selection at the end
    );
  }
}