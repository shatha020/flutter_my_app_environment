import 'package:flutter/material.dart';

//raghad colors
Color myGreenColor = Color(0xff53B175);
Color myGreyColor = Color(0xff4C4F4D);

//shatha colors
Color s_greenColor = Color(0xff227C70);
Color s_blueColor = Color(0xff1C315E);
Color s_subColor = Color(0xff88A47C);
Color s_softColor = Color(0xffE6E2C3);

Widget myCaroselImage(String title, String imageAssetUrl, String details) {
  return Padding(
    padding: EdgeInsets.all(5.0),
    child: Container(
      width: 300,
      child: Center(
          child: Padding(
        padding: EdgeInsets.all(7.0),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: details,
                    style: TextStyle(
                      color: const Color.fromARGB(255, 5, 103, 14),
                      fontSize: 11,
                    ),
                  ),
                  TextSpan(
                    text: 'اضغط هنا لعرض المزيد',
                    style: TextStyle(
                        color: const Color.fromARGB(255, 230, 3, 3),
                        fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      )),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
              opacity: .3,
              image: NetworkImage(imageAssetUrl),
              fit: BoxFit.cover)),
    ),
  );
}

//تصميم ازرار طرق الحفاظعلى البيئة
Widget envGridViewContainer(String imgUrl, String txt, Function() fun) {
  return GestureDetector(
    onTap: fun,
    child: Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
                color: const Color.fromARGB(154, 0, 0, 0),
                offset: Offset(0, 4),
                blurRadius: 4)
          ]),
      child: Column(
        children: [
          Image.asset(imgUrl),
          Text(
            txt,
            textAlign: TextAlign.center,
          )
        ],
      ),
    ),
  );
}

Widget addNewFoodTextField(
    String _hintText, TextEditingController _controller, IconData _icon) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: TextFormField(
      controller: _controller,
      decoration: InputDecoration(
          hintText: _hintText,
          suffixIcon: Icon(
            _icon,
            color: myGreenColor,
          )),
    ),
  );
}
