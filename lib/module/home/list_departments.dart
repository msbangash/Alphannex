import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/club_deatil%20screen.dart';
import 'package:alphannex/module/home/student_club.dart';

class ListDepartment extends StatefulWidget {
  final String? uniID;
  const ListDepartment({Key? key, this.uniID}) : super(key: key);

  @override
  State<ListDepartment> createState() => _ListDepartmentState();
}

class _ListDepartmentState extends State<ListDepartment> {
  String? query;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        title: Text('Departments'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 20,
          ),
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
                      hintText: 'Search departments',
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
                      .collection('departments')
                      .where('uni_id', isEqualTo: widget.uniID)
                      .snapshots()
                  : FirebaseFirestore.instance
                      .collection('departments')
                      .where('uni_id', isEqualTo: widget.uniID)
                      .where('search',
                          isGreaterThanOrEqualTo: query!.toLowerCase())
                      .where('search', isLessThan: query!.toLowerCase() + 'z')
                      .snapshots(),
              builder: (context, snapshot) {
                List<DocumentSnapshot> docs = [];

                if (snapshot.hasData && snapshot.data != null) {
                  docs = snapshot.data!.docs;
                }
                return Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(vertical: 10),
                    itemBuilder: (context, index) => StudentClubTile(
                      onPressed: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DetailPage(
                                      faculty: true,
                                      ID: docs[index].id,
                                      name: docs[index]['name'],
                                    )));
                      },
                      title: docs[index]['name'],
                      img: docs[index]['img'],
                      subTitle: docs[index]['email'],
                    ),
                    itemCount: docs.length,
                  ),
                );
              }),
        ],
      ),
    );
  }
}
