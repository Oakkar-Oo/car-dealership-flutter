import 'package:cloud_firestore/cloud_firestore.dart';
class DataAccess{

  Future addData(Map<String,dynamic> reginfo) async{

  return await FirebaseFirestore.instance
      .collection("cars")
      .doc()
      .set(reginfo);
}
Future <QuerySnapshot> getCarModel(String model)async{
    return  await FirebaseFirestore.instance
        .collection("cars")
        .where("Model",isEqualTo: model)
        .get();
  }
Future <QuerySnapshot> getCarBrand(String carBrand)async{
    return  await FirebaseFirestore.instance
        .collection("cars")
        .where("Brand",isEqualTo: carBrand)
        .get();
  }

Future deleteData(String id) async{
    return await FirebaseFirestore.instance
        .collection("cars")
        .doc(id)
        .delete();
}

Future updateData(String price,String id)async{
    return await FirebaseFirestore.instance
        .collection("cars")
        .doc(id)
        .update({"Selling Price":price});
}

}