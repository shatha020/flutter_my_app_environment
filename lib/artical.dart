import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Artical extends StatefulWidget {
  const Artical({super.key});

  @override
  State<Artical> createState() => _ArticalState();
}

class _ArticalState extends State<Artical> {
  TextEditingController _title = TextEditingController();
  TextEditingController _web = TextEditingController();
  TextEditingController _images = TextEditingController();
  TextEditingController _details = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              TextFormField(
                controller: _title,
                decoration: InputDecoration(
                  hintText: "إضافة عنوان للمقالة",
                  hintStyle: TextStyle(
                      color: const Color.fromARGB(255, 188, 184, 184),
                      fontSize: 16),
                ),
              ),
              TextFormField(
                controller: _web,
                decoration: InputDecoration(
                  hintText: "إضافة موقع ويب للمقالة",
                  hintStyle: TextStyle(
                      color: const Color.fromARGB(255, 188, 184, 184),
                      fontSize: 16),
                ),
              ),
              TextFormField(
                controller: _images,
                decoration: InputDecoration(
                  hintText: "إضافة  صورة للمقالة",
                  hintStyle: TextStyle(
                      color: const Color.fromARGB(255, 188, 184, 184),
                      fontSize: 16),
                ),
              ),
              TextFormField(
                controller: _details,
                decoration: InputDecoration(
                  hintText: "إضافة تفاصيل للمقالة",
                  hintStyle: TextStyle(
                      color: const Color.fromARGB(255, 188, 184, 184),
                      fontSize: 16),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  FirebaseFirestore.instance.collection("artecls").add({
                    "title": _title.text,
                    "details": _details.text,
                    "image": _images.text,
                    "web": _web.text,
                  });
                },
                child: Text(
                  "إضافة مقالة",
                  style: TextStyle(
                    color: Color.fromARGB(255, 227, 5, 5), // لون النص
                    fontSize: 18, // إضافة حجم الخط لضمان التنسيق
                    fontWeight: FontWeight.bold, // إضافة سماكة للخط (اختياري)
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
