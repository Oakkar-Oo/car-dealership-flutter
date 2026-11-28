import 'package:assignment/editCarScreen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'DataAccess.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Searchdata extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        
        primaryColor:Colors.amber,

        
        fontFamily: 'Times New Roman',

        

      ),
      home: Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Searching and Deleting Car')),
        ),
        body: Form1(),
      ),
    );
  }
}

class Form1 extends StatefulWidget {
  @override
  _FormState createState() => _FormState();
}

class _FormState extends State<Form1> {

  TextEditingController name = TextEditingController();
  String ans = '';
  String _searchQuery = '';
  String? model, carBrand, price, id, manufacturedYear, imageUrl;

  List<DocumentSnapshot> _cars = [];

  searchModel(String model) async {
    QuerySnapshot querySnapshot = await DataAccess().getCarModel(model);
    if (querySnapshot.docs.isNotEmpty) {
      setState(() {
        _cars = querySnapshot.docs;
      });
    } else {
      setState(() {
        _cars = [];
      });
      Fluttertoast.showToast(msg: 'Car not found',
      toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0);
    }
  }

  searchBrand(String carBrand) async {
    QuerySnapshot querySnapshot = await DataAccess().getCarBrand(carBrand);
    if (querySnapshot.docs.isNotEmpty) {
      setState(() {
        _cars = querySnapshot.docs;
      });
    } else {
      setState(() {
        _cars = [];
        Fluttertoast.showToast(msg: 'Car not found',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0);
      });
    }
  }

  deleteFb(String id) async {
    await DataAccess().deleteData(id);
    Fluttertoast.showToast(
        msg: "delete Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0);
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
                  controller: name,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(), labelText: 'Search'),
                ),
              ),
              ElevatedButton(
                  onPressed: () {
                    setState(() {
                      searchModel(name.text);
                      
                    });
                  },
                  child: Text('Search with model')),
                  ElevatedButton(
                  onPressed: () {
                    setState(() {
                      
                      searchBrand(name.text);
                    });
                  },
                  child: Text('Search with brand')),
              _cars.isNotEmpty
                  ? ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: _cars.length,
                      itemBuilder: (context, index) {
                        DocumentSnapshot document = _cars[index];

                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Image.network(
                                  document['Image Url'],
                                  width: 500,
                                  height: 150,
                                  fit: BoxFit.cover,
                                ),
                                Text(
                                  'Brand: ${document['Brand']}',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                Text('Model: ${document['Model']}'),
                                Text('Price: ${document['Selling Price']}'),
                                Text('Year of manufacture: ${document['Year of manufacture']}'),
                                ElevatedButton(
                                  onPressed: () {
                                    deleteFb(document.id);
                                  },
                                  child: Text('Delete'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )
                  : StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance.collection('cars').snapshots(),
                      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                        if (snapshot.hasError) {
                          return Text('Error: ${snapshot.error}');
                        }

                        switch (snapshot.connectionState) {
                          case ConnectionState.waiting:
                            return Text('Loading....');
                          default:
                            return ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: snapshot.data!.docs.length,
                              itemBuilder: (context, index) {
                                DocumentSnapshot document = snapshot.data!.docs[index];

                                return Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      children: [
                                        Image.network(
                                          document['Image Url'],
                                          width: 500,
                                          height: 150,
                                          fit: BoxFit.cover,
                                        ),
                                        Text(
                                          'Brand: ${document['Brand']}',
                                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                        ),
                                        Text('Model: ${document['Model']}'),
                                        Text('Price: \$${document['Selling Price'].toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}'),
                                        Text('Year of manufacture: ${document['Year of manufacture']}'),
                                        
                                        ElevatedButton(
                                        onPressed: () {
                                        Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                        builder: (context) => EditCarScreen(
                                          document: document,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Text('Edit'),
                                ),
                                ElevatedButton(
                                          onPressed: () {
                                            deleteFb(document.id);
                                          },
                                          child: Text('Delete'),
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                );
                              },
                            );
                        }
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

