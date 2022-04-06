import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/student_club.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic>? meet;
  final bool? faculty;
  final String? ID;
  final String? name;
  const DetailPage({
    Key? key,
    this.ID,
    this.name,
    this.faculty = false,
    this.meet,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        title: Text(name!),
      ),
      body: Column(
        children: [
          if (!faculty! && meet != null)
            Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Center(
                      child: Text(
                        'Time : ${meet!['time']}',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    height: 40,
                    width: double.infinity,
                    decoration: BoxDecoration(color: Colors.blue.shade900),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text('Bio : ${meet!['bio']}'),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Location : ${meet!['loc']}'),
                        Text('Building : ${meet!['building']}'),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ID : ${meet!['id']}'),
                        Text('Password : ${meet!['pass']}'),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    child: CupertinoButton(
                      onPressed: () {
                        launch(meet!['link']);
                      },
                      padding: EdgeInsets.zero,
                      child: Center(
                        child: Text(
                          'Join Zoom Meeting',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    height: 40,
                    width: double.infinity,
                    decoration: BoxDecoration(color: Colors.blue.shade900),
                  )
                ],
              ),
              clipBehavior: Clip.antiAlias,
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(.15), blurRadius: 15)
                  ],
                  color: Colors.white),
              width: double.infinity,
            ),
          StreamBuilder<QuerySnapshot>(
              stream: faculty ?? false
                  ? FirebaseFirestore.instance
                      .collection('faculty')
                      .where('dept_id', isEqualTo: ID)
                      .snapshots()
                  : FirebaseFirestore.instance
                      .collection('team')
                      .where('club_id', isEqualTo: ID)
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
                    itemBuilder: (context, index) => faculty ?? false
                        ? StudentClubTile(
                            student: false,
                            onPressed: () {},
                            title: docs[index]['name'],
                            img: docs[index]['img'],
                            email: docs[index]['email'],
                            subTitle: docs[index]['role'],
                          )
                        : StudentClubTile(
                            student: true,
                            onPressed: () {},
                            linkin: docs[index]['linkedIn'],
                            title: docs[index]['fullName'],
                            img: docs[index]['photoURL'],
                            subTitle: docs[index]['title'],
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
