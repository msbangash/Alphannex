import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/student_club.dart';

class ListHealthServices extends StatelessWidget {
  final String? uniID;
  const ListHealthServices({Key? key, this.uniID}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        title: Text('Student Health Services'),
      ),
      body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('studenthealthservices')
              .where('uni_id', isEqualTo: uniID)
              .snapshots(),
          builder: (context, snapshot) {
            List<DocumentSnapshot> docs = [];

            if (snapshot.hasData && snapshot.data != null) {
              docs = snapshot.data!.docs;
            }
            return ListView.builder(
              padding: EdgeInsets.symmetric(
                vertical: 10,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.network(docs[index]['img']),
                          Text(docs[index]['email']),
                          Text(docs[index]['location']),
                          Text(docs[index]['phone']),
                          SizedBox(
                            height: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Services',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              ...docs[index]['services'].map((e) {
                                return Row(
                                  children: [
                                    CircleAvatar(
                                        radius: 4,
                                        backgroundColor: Colors.black),
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text(e),
                                  ],
                                );
                              })
                            ],
                          ),
                        ],
                      ),
                    ),
                    StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('faculty')
                            .where('dept_id', isEqualTo: docs[index].id)
                            .snapshots(),
                        builder: (context, snapshot) {
                          List<DocumentSnapshot> docs = [];

                          if (snapshot.hasData && snapshot.data != null) {
                            docs = snapshot.data!.docs;
                          }
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(vertical: 10),
                            itemBuilder: (context, index) => StudentClubTile(
                              student: false,
                              onPressed: () {},
                              title: docs[index]['name'],
                              email: docs[index]['email'],
                              img: docs[index]['img'],
                              subTitle: docs[index]['role'],
                            ),
                            itemCount: docs.length,
                          );
                        })
                  ],
                );
              },
              itemCount: docs.length,
            );
          }),
    );
  }
}
