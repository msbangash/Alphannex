import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/universityDetails.dart';

class UniversityTile extends StatelessWidget {
  final String? name;
  final String? address;
  final String? phone;
  final DocumentSnapshot? doc;
  final String? img;
  const UniversityTile(
      {Key? key, this.name, this.doc, this.img, this.address, this.phone})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        FocusScope.of(context).requestFocus(FocusNode());
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => UniversityDetails(doc: doc)));
      },
      child: Container(
        height: 100,
        child: Row(
          children: [
            Container(
              child: Image.network(
                img!,
                fit: BoxFit.contain,
              ),
              padding: EdgeInsets.all(10),
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            SizedBox(
              width: 15,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  address!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  phone!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            )
          ],
        ),
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(.015), blurRadius: 10)
            ],
            color: Colors.blue.shade900,
            borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
