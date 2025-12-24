import 'package:allen/openai_service.dart';
import 'package:allen/pallete.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import 'feature_box.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final speechToText = SpeechToText();
  final FlutterTts flutterTts = FlutterTts();
  String lastWords ='';
  final OpenAIService openAIService = OpenAIService();
  String? generatedContent;
  String? generatedImageUrl;


  @override
  void initState() {
    super.initState();
    initSpeechToText();
    initTextToSpeech();
  }


  Future<void> initTextToSpeech() async {
    await flutterTts.setSharedInstance(true);
    setState(() {});
  }

  Future<void> initSpeechToText() async{
    await speechToText.initialize();
    setState(() {});
  }

  Future<void> startListening() async {
    await speechToText.listen(onResult: onSpeechResult);
    setState(() {});
  }


  Future<void> stopListening() async {
    await speechToText.stop();
    setState(() {});
  }


  void onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      lastWords = result.recognizedWords;
    });
  }


  Future<void> systemSpeak(String content) async {
    await flutterTts.speak(content);
  }

  @override
  void dispose() {
    super.dispose();
    speechToText.stop();
    flutterTts.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // aap bar
        title: BounceInDown
          (child: const Text('BadBitch')), // text lane ke liye
        leading: const Icon(Icons.menu), //menu baar lane ke liye
        centerTitle: true, // center mai lane ke liye
      ),
      body: SingleChildScrollView(          // *MOST IMP* Scroller lane ke liye
        child: Column(
          //virtual assistant picture
          children: [
            ZoomIn(
              child: Stack(
                children: [
                  Center(
                    // yaha hmne wrap kr diya hai center se
                    child: Container(
                      height: 120,
                      width: 120,
                      margin: const EdgeInsets.only(
                        top: 4,
                      ), //sizedbox ue kr lo ya fer margin
                      decoration: const BoxDecoration(
                        color: Pallete.assistantCircleColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Container(
                    height: 123,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage('assets/images/virtualAssistant.png'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // chat bubble
            Visibility(
              visible: generatedImageUrl == null,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                margin: const EdgeInsets.symmetric(
                  horizontal: 40,
                ).copyWith(top: 30),
                decoration: BoxDecoration(
                  border: Border.all(color: Pallete.borderColor),

                  borderRadius: BorderRadius.circular(20).copyWith(
                    topLeft: Radius.zero, // lept top wale se round hta dene ke liye
                  ),
                ),

                child:  Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    generatedContent == null ? "Hey Sexy, what task can I do for you?"
                    :generatedContent!, // first text by allen
                    style: TextStyle(
                      fontFamily: 'Cera Pro',
                      color: Pallete.mainFontColor,
                      fontSize: generatedContent == null ? 25 : 18,
                    ),
                  ),
                ),
              ),
            ),
            if(generatedImageUrl!=null) Padding(
              padding: const EdgeInsets.all(10.0),
              child: ClipRRect( borderRadius: BorderRadius.circular(20),
                  child : Image.network(generatedImageUrl!)),
            ),

            Visibility(
              visible: generatedContent == null && generatedImageUrl == null,
              child: Container(
                padding: const EdgeInsets.all(
                  10,
                ), // har side ke 10 10 ka gap de diya yaha
                alignment:
                Alignment.centerLeft, // center left mai align krne ke liye
                margin: const EdgeInsets.only(top: 10, left: 22),
                child: const Text(
                  "Here are some few features",
                  style: TextStyle(
                    fontFamily: 'Cera Pro',
                    color: Pallete.mainFontColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            //Features list
            Visibility(
              visible: generatedContent == null && generatedImageUrl == null,
              child: Column(
                children: [
                  FeaturesBox(
                    color: Pallete.firstSuggestionBoxColor,
                    headerText: 'Chat GPt',
                    descriptionText:
                    'A smater way to stay organised and informed with ChatGPT',
                  ),

                  FeaturesBox(
                    color: Pallete.secondSuggestionBoxColor,
                    headerText: 'Dall-E',
                    descriptionText:
                    'Get inspired and stay creative with your personal assistant powered by Dall-E',
                  ),


                  FeaturesBox(
                    color: Pallete.thirdSuggestionBoxColor,
                    headerText: 'Smart Voice Assistant',
                    descriptionText:
                    'Get the best of both worlds with a voice assistant powered by Dall-E and ChatGPT',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Pallete.firstSuggestionBoxColor,
        onPressed: () async {
          if(await speechToText.hasPermission && speechToText.isNotListening) {
            await startListening();
          } else if(speechToText.isListening) {
            final speech = await openAIService.isArtPromptAPI(lastWords);
            if(speech.contains('https')) {
              generatedImageUrl = speech;
              generatedContent = null;
              setState(() {});
            } else {
              generatedImageUrl = null;
              generatedContent = speech;
              setState(() {});
              await systemSpeak(speech);
            }

            await stopListening();
          } else {
            initSpeechToText();
          }
        },
      child:  Icon(speechToText.isListening ? Icons.stop : Icons.mic),),
    );
  }
}
