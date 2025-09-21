import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:environment/constants.dart';
import 'package:environment/details_page.dart';
import 'package:environment/gemini_ai.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:url_launcher/url_launcher.dart';

class SHomeScreen extends StatefulWidget {
  const SHomeScreen({super.key});

  @override
  State<SHomeScreen> createState() => _SHomeScreenState();
}

class _SHomeScreenState extends State<SHomeScreen> {
  // 🔹 قائمة تحتوي على بيانات الأقسام
  final List<Map<String, dynamic>> sections = [
    {
      "image": "images/c_1.png",
      "title": "قلل من استخدام البلاستيك",
      "description":
          """استخدم (حاوية السفر متعددة الاستخدام) بدلًا من العبوات البلاستيكية ذات الاستخدام الواحد🌍
بدلًا من شراء زجاجات المياه البلاستيكية أو أكياس التسوق أو أواني الطعام التي تُرمى بعد الاستخدام، احمل معك دائمًا زجاجة مياه قابلة لإعادة الاستخدام، وأدوات طعام معدنية أو خشبية، وكيس قماش متعدد الاستخدامات.
💡 لماذا هذه النصيحة مميزة؟
•	عملية وسهلة التطبيق: يمكنك حمل هذه الأدوات في حقيبتك بسهولة.
•	توفر المال: تقليل شراء المنتجات البلاستيكية يقلل من النفقات على المدى الطويل.
•	تساعد في تقليل النفايات: كل مرة تستخدم فيها أدواتك الخاصة، تمنع قطعة بلاستيك أخرى من تلويث البيئة!
🌍✨ جرّب هذه العادة اليوم، وكن جزءًا من الحل! ✨♻
""",
    },
    {
      "image": "images/c_2.png",
      "title": "أزرع شجرة",
      "description": """ازرع شجرة محلية، واعتنِ بها بحكمة!
اختر أشجارًا محلية تتناسب مع بيئتك، لأنها تحتاج إلى كمية أقل من المياه والأسمدة، وتوفر موطنًا طبيعيًا للحياة البرية. استخدم مياه الأمطار لجذب جذورها بعمق، وغطِّ التربة حولها بالنشارة الطبيعية (مثل أوراق الأشجار الجافة) للحفاظ على الرطوبة وتقليل التبخر. 🌳💧
بهذه الطريقة، لن تزرع مجرد شجرة، بل ستُنشئ نظامًا بيئيًا صغيرًا مستدامًا! 🍃💚
""",
    },
    {
      "image": "images/c_3.png",
      "title": "استخدم منتجات صديقة للبيئة",
      "description":
          """نصيحة مميزة: جرب (الاستهلاك الذكي) عبر شراء المنتجات القابلة لإعادة التعبئة بدلًا من المنتجات ذات الاستخدام الواحد. 🌱✨
💡 كيف ينجح ذلك؟
🔹 استخدم زجاجات المياه القابلة لإعادة الاستخدام بدلًا من البلاستيك.
🔹 اختر عبوات الشامبو والصابون القابلة لإعادة التعبئة لتقليل النفايات البلاستيكية.
🔹 استخدم أكياس التسوق القماشية بدلًا من الأكياس البلاستيكية.
✅ بهذه الخطوة البسيطة، ستقلل من استهلاك البلاستيك، وتوفر المال، وتدعم الشركات التي تهتم بالاستدامة! 💚♻️

""",
    },
    {
      "image": "images/c_4.png",
      "title": "قلل، استخدمها مرة أخرى، وأعد التدوير",
      "description":
          """✨ تحويل الملابس القديمة إلى حقائب تسوق قابلة لإعادة الاستخدام✨
🔹 التقليل: بدلاً من شراء أكياس بلاستيكية أو ورقية جديدة، يمكنك تقليل استهلاك الموارد باستخدام البدائل المستدامة.
🔹 إعادة الاستخدام: قم بتحويل القمصان أو الجينز القديم إلى حقائب تسوق قوية، مما يمنحها حياة جديدة بدلًا من التخلص منها.
🔹 إعادة التدوير: إذا أصبحت هذه الحقائب غير صالحة للاستخدام لاحقًا، يمكن تقطيعها لاستخدامها كأقمشة تنظيف أو إعادة تدويرها كمنسوجات.
بهذه الطريقة، تقلل النفايات، تستفيد من الأشياء القديمة، وتساعد في الحفاظ على البيئة بطريقة عملية ومبتكرة! 🌱♻️
""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // right-to-left
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: s_greenColor,
          title: Image.asset("images/shatha_logo.png"),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.translate_outlined,
                color: s_softColor,
              ),
            )
          ],
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 15),
                Text(
                  "آخر المقالات",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  height: 100,
                  child: StreamBuilder(
                      stream: FirebaseFirestore.instance
                          .collection("artecls")
                          .snapshots(),
                      builder:
                          (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                        final _artecls = snapshot.data?.docs;

                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          //this code will show a circular progress indicator on Flutter app screen
                          return const CircularProgressIndicator();
                        }
                        return ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _artecls?.length,
                            itemBuilder: (context, index) {
                              final Uri _url =
                                  Uri.parse(_artecls?[index]["web"]);
                              return GestureDetector(
                                onTap: () {
                                  launchUrl(_url);
                                },
                                child: myCaroselImage(
                                    _artecls?[index]["title"],
                                    _artecls?[index]["image"],
                                    _artecls?[index]["details"]),
                              );
                            });
                      }),
                  // child: CarouselView(itemExtent: 300, children: [
                  //   myCaroselImage("images/env_1.png"),
                  //   myCaroselImage("images/env_2.png"),
                  //   myCaroselImage("images/env_3.jpeg"),
                  //   myCaroselImage("images/env_4.webp"),
                  // ]),
                ),
                SizedBox(height: 15),
                Text(
                  "طرق للحفاظ على البيئة",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  height: 500,
                  padding: EdgeInsets.all(30),
                  child: GridView.builder(
                    itemCount: sections.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {
                      return envGridViewContainer(
                        sections[index]["image"],
                        sections[index]["title"],
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailPage(
                                title: sections[index]["title"],
                                description: sections[index]["description"],
                                image: sections[index]["image"],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text("الأشجار تمتص الكربون "),
                        CircularPercentIndicator(
                          radius: 30.0,
                          lineWidth: 5.0,
                          percent: 0.25,
                          center: Text("25%"),
                          progressColor: Colors.green,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "تقليل التلوث  \n بإعاده تدوير البلاستيك ",
                          textAlign: TextAlign.center,
                        ),
                        CircularPercentIndicator(
                          radius: 30.0,
                          lineWidth: 5.0,
                          percent: 0.5,
                          center: Text("50%"),
                          progressColor: Colors.blue,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "توفير الطاقه \n بإعادة تدوير الألمنيوم",
                          textAlign: TextAlign.center,
                        ),
                        CircularPercentIndicator(
                          radius: 30.0,
                          lineWidth: 5.0,
                          percent: 0.95,
                          center: Text("95%"),
                          progressColor: Colors.orange,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 25,
                )
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
                context: context,
                builder: (BuildContext) {
                  return AlertDialog(
                      title: Center(
                        child: Text(
                          "اسألني أي شيء خاص بالبيئة",
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                      content: Container(height: 300, child: GeminiAi()));
                });
          },
          tooltip: "مساعد ذكي",
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.chat_bubble),
              // Text("AI Bot")
            ],
          ),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(
                  child: Center(
                child: Lottie.asset('images/girl_study.json'),
                // Text("WELCOME"),
              )
                  // Image.asset("images/shatha_logo.png")
                  ),
              ListTile(
                title: Text("Settings"),
                subtitle: Text("this is for app settings"),
                trailing: Icon(Icons.send),
                leading: Icon(Icons.settings),
                onTap: () {},
              ),
              ListTile(
                title: Text("Home Page"),
                subtitle: Text("return to home page"),
                trailing: Icon(Icons.send),
                leading: Icon(Icons.home),
                onTap: () {},
              ),
              ListTile(
                title: Text("Share"),
                subtitle: Text("share app on social media"),
                trailing: Icon(Icons.send),
                leading: Icon(Icons.share),
                onTap: () {},
              )
            ],
          ),
        ),
      ),
    );
  }
}
