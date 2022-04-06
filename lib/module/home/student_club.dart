import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/club_deatil%20screen.dart';
import 'package:url_launcher/url_launcher.dart';

class ListStudentClub extends StatefulWidget {
  final String? uniID;
  const ListStudentClub({Key? key, this.uniID}) : super(key: key);

  @override
  State<ListStudentClub> createState() => _ListStudentClubState();
}

class _ListStudentClubState extends State<ListStudentClub> {
  String? query;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        title: Text('Student Clubs'),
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
                      hintText: 'Search Clubs',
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
                      .collection('clubs')
                      .where('uni_id', isEqualTo: widget.uniID)
                      .snapshots()
                  : FirebaseFirestore.instance
                      .collection('clubs')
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
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DetailPage(
                                      meet: (docs[index].data()
                                                  as Map<String, dynamic>)
                                              .containsKey('meeting')
                                          ? docs[index]['meeting']
                                          : null,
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

class StudentClubTile extends StatelessWidget {
  final bool? student;
  final String? linkin;
  final String? title;
  final String? img;
  final String? email;
  final String? subTitle;
  final VoidCallback? onPressed;
  const StudentClubTile(
      {Key? key,
      this.title,
      this.img,
      this.subTitle,
      this.onPressed,
      this.student,
      this.linkin,
      this.email})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(student ?? false
                  ? 0
                  : email != null
                      ? 0
                      : 8),
              child: Center(
                child: Image.network(
                  img!,
                  fit: student ?? false ? BoxFit.cover : BoxFit.contain,
                ),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              width: 80,
            ),
            SizedBox(
              width: 20,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width - 140,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        subTitle!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (email != null)
                        Text(
                          email!,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                  if (student ?? false)
                    Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: GestureDetector(
                        onTap: () {
                          launch(linkin!);
                        },
                        child: Image.network(
                          'https://cdn-icons-png.flaticon.com/512/174/174857.png',
                          width: 30,
                          color: Colors.white,
                        ),
                      ),
                    )
                ],
              ),
            )
          ],
        ),
        margin: EdgeInsets.symmetric(vertical: 5, horizontal: 18),
        height: 80,
        width: double.infinity,
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10)
        ], borderRadius: BorderRadius.circular(8), color: Colors.blue.shade900),
      ),
    );
  }
}
