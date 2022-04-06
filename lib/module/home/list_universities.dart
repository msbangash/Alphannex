import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/widgets/universityTile.dart';

class ListUniversitiesScreen extends StatefulWidget {
  const ListUniversitiesScreen({Key? key}) : super(key: key);

  @override
  State<ListUniversitiesScreen> createState() => _ListUniversitiesScreenState();
}

class _ListUniversitiesScreenState extends State<ListUniversitiesScreen> {
  String? query;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        title: Text(
          'Universities',
          // style: TextStyle(fontFamily: GoogleFonts.kaushanScript().fontFamily),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  SizedBox(
                    width: 14,
                  ),
                  Icon(
                    CupertinoIcons.search,
                    color: Colors.black.withOpacity(.5),
                  ),
                  SizedBox(
                    width: 14,
                  ),
                  Expanded(
                      child: TextField(
                    onChanged: (v) {
                      setState(() {
                        query = v;
                      });
                    },
                    decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: 'Search universities',
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(.5),
                        )),
                  )),
                ],
              ),
              height: 45,
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(.2), blurRadius: 10)
              ], color: Colors.white, borderRadius: BorderRadius.circular(12)),
            ),
            StreamBuilder<QuerySnapshot>(
                stream: query == null || query == ''
                    ? FirebaseFirestore.instance
                        .collection('universities')
                        .snapshots()
                    : FirebaseFirestore.instance
                        .collection('universities')
                        .where('search',
                            isGreaterThanOrEqualTo: query!.toLowerCase())
                        .where('search', isLessThan: query!.toLowerCase() + 'z')
                        .snapshots(),
                builder: (context, snapshot) {
                  print(snapshot.error);
                  List<DocumentSnapshot> docs = [];

                  if (snapshot.hasData && snapshot.data != null) {
                    docs = snapshot.data!.docs;
                  }
                  return Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      itemBuilder: (context, index) => UniversityTile(
                        name: docs[index]['name'],
                        doc: docs[index],
                        img: docs[index]['img'],
                        address: docs[index]['address'],
                        phone: docs[index]['phone'],
                      ),
                      itemCount: docs.length,
                    ),
                  );
                }),
          ],
        ),
      ),
    );
  }
}
