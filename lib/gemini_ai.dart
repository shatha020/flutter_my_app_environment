import 'package:environment/constants.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:lottie/lottie.dart';

class GeminiAi extends StatefulWidget {
  const GeminiAi({super.key});

  @override
  State<GeminiAi> createState() => _GeminiAiState();
}

final model = GenerativeModel(
  model: 'gemini-2.0-flash',
  apiKey: "AIzaSyDKGDsDR0ErcVXv8vHJI5HCLZsmu_MjpSg",
  generationConfig: GenerationConfig(
    temperature: 1,
    topK: 40,
    topP: 0.95,
    maxOutputTokens: 8192,
    responseMimeType: 'text/plain',
  ),
  systemInstruction: Content.system(
      'نصيحه تشجع الانسان على الاهتمام بالبيئة\n مكونه من سطرين'),
);
String messages = "";
TextEditingController chat_messages = TextEditingController();

class _GeminiAiState extends State<GeminiAi> {
  final chat = model.startChat();
  final message = 'عبارة للتحفيز عن الحفاظ على البيئة';
  Future<void> stsrt_message() async {
    final content = Content.text(message);

    final response = await chat.sendMessage(content);
    setState(() {
      messages = response.text!;
    });
    print(response.text);
  }

  Future<void> _generateHelloMessage(String msg) async {
    final content = Content.text(msg);
    final response = await chat.sendMessage(content);
    setState(() {
      messages = response.text!;
    });
    print(response.text);
  }

  void chek_Api() {
    final apiKey = "AIzaSyDKGDsDR0ErcVXv8vHJI5HCLZsmu_MjpSg";
    if (apiKey == null) {
      stderr.writeln(r'No $GEMINI_API_KEY environment variable');
      exit(1);
    }
  }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Text(messages),
//           ElevatedButton(
//               onPressed: () {
//                 stsrt_message();
//               },
//               child: Text("اضغط هنا "))
//         ],
//       ),
//     );
//   }
// }
// AIzaSyDKGDsDR0ErcVXv8vHJI5HCLZsmu_MjpSg

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                      padding: messages == ""
                          ? EdgeInsets.all(0)
                          : EdgeInsets.all(8),
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: myGreyColor,
                          borderRadius: BorderRadius.circular(15)),
                      child: Text(
                        messages,
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
                      )),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: TextFormField(
                      controller: chat_messages,
                      style: TextStyle(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                          hintText: "أكتب سؤالك عن البيئة",
                          hintStyle: TextStyle(
                              color: const Color.fromARGB(255, 200, 199, 199),
                              fontSize: 11),
                          fillColor: const Color.fromARGB(255, 111, 55, 38),
                          filled: true,
                          border: InputBorder.none,
                          suffixIcon: IconButton(
                              onPressed: () {
                                _generateHelloMessage(chat_messages.text);
                                chat_messages.clear();
                              },
                              icon: Icon(
                                Icons.send,
                                color: Colors.white,
                              ))),
                    ),
                  ),
                  // SizedBox(height: 15,),
                  // ElevatedButton(
                  //   onPressed: (){
                  //     _generateHelloMessage(_chatMesssage.text);
                  //   },
                  //   child: Text("إبدأ")),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
