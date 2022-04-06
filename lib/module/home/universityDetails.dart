import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/health_services.dart';
import 'package:alphannex/module/home/list_departments.dart';
import 'package:alphannex/module/home/student_club.dart';
import 'package:url_launcher/url_launcher.dart';

class UniversityDetails extends StatefulWidget {
  final DocumentSnapshot? doc;
  const UniversityDetails({Key? key, this.doc}) : super(key: key);

  @override
  State<UniversityDetails> createState() => _UniversityDetailsState();
}

class _UniversityDetailsState extends State<UniversityDetails> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        title: Text(widget.doc!['name']),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 280,
              width: double.infinity,
              child: Image.network(
                widget.doc!['img'],
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              color: Colors.blue.shade900.withOpacity(.2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.doc!['name'],
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.not_listed_location,
                            size: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            widget.doc!['address'],
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.phone,
                            size: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            widget.doc!['phone'],
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          )
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                      onPressed: () {
                        launch(widget.doc!['map']);
                      },
                      icon: Icon(
                        CupertinoIcons.location_circle,
                        color: Colors.blue.shade900,
                        size: 30,
                      ))
                ],
              ),
            ),
            Divider(),
            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  ServiceCard(
                    label: 'Student Clubs',
                    icon: Icons.people_outline,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ListStudentClub(
                                    uniID: widget.doc!.id,
                                  )));
                    },
                  ),
                  ServiceCard(
                    label: 'Departments',
                    icon: Icons.business,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ListDepartment(
                                    uniID: widget.doc!.id,
                                  )));
                    },
                  ),
                  ServiceCard(
                    label: 'Health Services',
                    icon: Icons.medical_services_outlined,
                    onPressed: () {
                      FocusScope.of(context).requestFocus(FocusNode());
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ListHealthServices(
                                    uniID: widget.doc!.id,
                                  )));
                    },
                  ),
                ],
              ),
            ),

            // PrimaryButton(
            //   color: Colors.blue,
            //   label: 'Student Health Services',
            //   icon: Icons.medical_services_sharp,
            //   onPressed: () {
            //
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final IconData? icon;
  final String? label;
  final VoidCallback? onPressed;

  const ServiceCard({
    Key? key,
    this.icon,
    this.label,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 32,
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              label!,
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
            )
          ],
        ),
        width: 100,
        height: 100,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.blue.shade900),
      ),
    );
  }
}
