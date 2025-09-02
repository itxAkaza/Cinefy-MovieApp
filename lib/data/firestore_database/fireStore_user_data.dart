
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FireStoreUserDataServices
{

  final fireStoreRef = FirebaseFirestore.instance;
  final FirRef = FirebaseFirestore.instance.collection("user");



  String? get userId {
    print("Current User ID: ${FirebaseAuth.instance.currentUser?.uid}");
    return FirebaseAuth.instance.currentUser?.uid as String;
  }

  String? get useremail {
    print("Current User email: ${FirebaseAuth.instance.currentUser?.email}");
    return FirebaseAuth.instance.currentUser?.email as String;
  }

  Future<String> getUserName() async {
    DocumentSnapshot docRef = await FirRef.doc(userId).get();
    return docRef.get('name') ?? 'No Name';
  }

  Future<void> storeMovie(String url,String title,String movieId,String vote)async
  {
    String userid=userId.toString();

    final saveRef=fireStoreRef.collection("userData").doc(userid).collection("data");

    await saveRef.doc(movieId).set({

      "url":url,
      "title":title,
      "movieId":movieId,
      "vote":vote
    });



  }


  Stream<List<Map<String, dynamic>>> getUserdata() {
    String userid = userId.toString();

    final listRef = fireStoreRef.collection("userData").doc(userid).collection("data");

    // is na yaha query snapshot return kia. is ma sara docs hota ha. .get one time or .snapshot contiious
    return listRef.snapshots().map((snapshot) {

      // yaha sa single doc mil raha ha. us ka map ma convert kr raha ha
      return snapshot.docs.map((doc) {
        final data= doc.data() as Map<String, dynamic>;
        return data;
      }).toList();
      // this things is like Query snapshot is like list. you take item. convert them
      // to map. again give it back with return. after that .list wrap them into a list

      //this outer thing map is a stream. Stream(QuerySnapshot)
    });

  }

  Future<void> delDocument(String id)async
  {

    String userid = userId.toString();
    await fireStoreRef.collection("userData").doc(userid).collection("data").doc(id).delete();

  }







}