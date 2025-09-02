

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirestoreAuthServices{

  final fireStoreRef = FirebaseFirestore.instance.collection("user");


  Future<void> saveUser(String email,String uid,String name)async
  {
    await fireStoreRef.doc(uid).set({

      "email":email,
      "uid":uid,
      "name":name
    });


  }


}