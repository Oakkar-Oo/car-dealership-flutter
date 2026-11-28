import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'DataAccess.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'search.dart';

class Register extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primaryColor: Colors.blue,
        fontFamily: 'Times New Roman',
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Import New Car To Store')),
        ),
        body: CarForm(),
      ),
    );
  }
}

class CarForm extends StatefulWidget {
  @override
  _CarFormState createState() => _CarFormState();
}

class _CarFormState extends State<CarForm> {
  TextEditingController model = TextEditingController();
  TextEditingController carBrand = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController manufacturedYear = TextEditingController();
  TextEditingController imageUrl = TextEditingController();
  TextEditingController currency = TextEditingController();
  String ans = '';

  uploadFB() async {
    try {
      double purchasePrice = double.parse(price.text.replaceAll(',', ''));
      double exchangeRate = double.parse(currency.text.replaceAll(',', ''));
      double sellingPrice = (purchasePrice * 0.3 + purchasePrice) * exchangeRate;

      Map<String, dynamic> uploadfb = {
        "Brand": carBrand.text,
        "Model": model.text,
        "Purchase Price": price.text,
        "Selling Price": sellingPrice.toString(),
        "Year of manufacture": manufacturedYear.text,
        "Image Url": imageUrl.text,
      };

      print("Uploading data to Firebase: $uploadfb");
      await DataAccess().addData(uploadfb);
      print("Data uploaded successfully");

      Fluttertoast.showToast(
        msg: "Data Uploaded Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    } catch (e) {
      print("Error uploading data to Firebase: $e");
      Fluttertoast.showToast(
        msg: "Error uploading data: $e",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          margin: EdgeInsets.all(15),
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: carBrand,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter Brand',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: model,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter Car Model',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: price,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter Car Purchase Price',
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    ThousandsSeparatorInputFormatter(),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: currency,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter Currency',
                  ),
                  inputFormatters: [
                    ThousandsSeparatorInputFormatter(),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: manufacturedYear,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter Manufactured Year',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: imageUrl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter Image URL',
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  uploadFB();
                },
                child: Text('Register'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return Searchdata();
                  }));
                },
                child: Text('Search'),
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

    // Preserve cursor position
    int selectionIndex = newValue.selection.end;

    // Remove all characters except digits and decimal point
    final text = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');
    if (text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Split the input into integer and decimal parts
    List<String> parts = text.split('.');
    String intPart = parts[0];
    String decimalPart = parts.length > 1 ? parts[1] : '';

    // Format the integer part with thousands separators
    String formattedIntPart = intPart.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );

    // Combine the formatted integer part with the decimal part
    String formattedText = decimalPart.isNotEmpty
        ? '$formattedIntPart.$decimalPart'
        : formattedIntPart;

    // Adjust the cursor position based on the formatted text
    selectionIndex += formattedText.length - newValue.text.length;

    // Return the formatted text with the adjusted cursor position
    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}