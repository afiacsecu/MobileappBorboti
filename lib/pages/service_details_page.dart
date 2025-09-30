import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ServiceDetailPage extends StatefulWidget {
  final String serviceName;
  final String description;
  final String? imagePath;

  const ServiceDetailPage({
    Key? key,
    required this.serviceName,
    required this.description,
    this.imagePath,
  }) : super(key: key);

  @override
  _ServiceDetailPageState createState() => _ServiceDetailPageState();
}

class _ServiceDetailPageState extends State<ServiceDetailPage> {
  final FlutterTts _flutterTts = FlutterTts();
  bool isPlaying = false;

  Future<void> _speak(String text, String languageCode) async {
    await _flutterTts.setLanguage(languageCode); // "bn-BD" বাংলা, "en-US" ইংরেজি
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
    setState(() {
      isPlaying = true;
    });
  }

  Future<void> _stop() async {
    await _flutterTts.stop();
    setState(() {
      isPlaying = false;
    });
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.serviceName, style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 3, 119, 18),
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🌿 Gradient Header with Image/Icon
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 3, 119, 18),
                    const Color.fromARGB(255, 38, 133, 54),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 98, 158, 130).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: widget.imagePath != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.asset(
                              widget.imagePath!,
                              width: 30,
                              height: 30,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  _getIconForService(widget.serviceName),
                                  color: Colors.white,
                                  size: 30,
                                );
                              },
                            ),
                          )
                        : Icon(
                            _getIconForService(widget.serviceName),
                            color: Colors.white,
                            size: 30,
                          ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      widget.serviceName,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),

            // 📝 Description Section
            Text(
              'বিস্তারিত তথ্য',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color.fromARGB(255, 3, 119, 18).withOpacity(0.2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                widget.description,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.justify,
              ),
            ),

            SizedBox(height: 16),

            // 🔊 TTS Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () => _speak(widget.description, "bn-BD"),
                  icon: Icon(Icons.volume_up),
                  label: Text("বাংলা শুনুন"),
                ),
                SizedBox(width: 12),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () => _speak(widget.description, "en-US"),
                  icon: Icon(Icons.volume_up),
                  label: Text("English"),
                ),
                SizedBox(width: 12),
                if (isPlaying)
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: _stop,
                    icon: Icon(Icons.stop),
                    label: Text("Stop"),
                  ),
              ],
            ),

            SizedBox(height: 24),

            // 💡 Tips Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.green[200]!,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.amber[700], size: 20),
                      SizedBox(width: 8),
                      Text(
                        'গুরুত্বপূর্ণ টিপস',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green[800],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    _getTipsForService(widget.serviceName),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.green[700],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 32),

            // 🔙 Back Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, color: Colors.white),
                label: Text('ফিরে যান',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 3, 119, 18),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🟢 Utility Functions
  IconData _getIconForService(String serviceName) {
    switch (serviceName) {
      case 'জমি নির্বাচন':
        return Icons.assignment_turned_in;
      case 'জমি চাষ':
        return Icons.agriculture;
      case 'বীজ নির্বাচন':
        return Icons.eco;
      case 'বীজ প্রবৃদ্ধি ও বপন':
        return Icons.grass;
      case 'চারা রোপণ':
        return Icons.local_florist;
      case 'সার ও সেচ ব্যবস্থাপনা':
        return Icons.water_drop;
      case 'রোগ ও প্রতিকার':
        return Icons.bug_report;
      case 'ফসল সংগ্রহ ও সংরক্ষণ':
        return Icons.agriculture;
      default:
        return Icons.info;
    }
  }

  String _getTipsForService(String serviceName) {
    switch (serviceName) {
      case 'জমি নির্বাচন':
        return '• মাটির পিএইচ ৬.০-৭.৫ এর মধ্যে রাখুন\n• জমিতে জৈব পদার্থের পরিমাণ যাচাই করুন\n• পানি নিষ্কাশনের ব্যবস্থা নিশ্চিত করুন';
      case 'জমি চাষ':
        return '• শুকনো আবহাওয়ায় চাষ দিন\n• মাটি ভেজা থাকলে চাষ দেবেন না\n• চাষের পর ১-২ দিন রোদে শুকিয়ে নিন';
      case 'বীজ নির্বাচন':
        return '• অনুমোদিত জাতের বীজ ব্যবহার করুন\n• বীজের অংকুরোদগম ক্ষমতা ৮০% এর উপরে হতে হবে\n• পুরাতন বীজ ব্যবহার করবেন না';
      case 'বীজ প্রবৃদ্ধি ও বপন':
        return '• বপনের আগে বীজ শোধন করুন\n• উপযুক্ত দূরত্ব বজায় রাখুন\n• বপনের পর হালকা পানি দিন';
      case 'চারা রোপণ':
        return '• সকাল বা বিকালে চারা রোপণ করুন\n• রোপণের পর ছায়া দিন\n• প্রথম ২-৩ দিন বেশি যত্ন নিন';
      case 'সার ও সেচ ব্যবস্থাপনা':
        return '• মাটি পরীক্ষা করে সার দিন\n• নিয়মিত কিন্তু অতিরিক্ত পানি দেবেন না\n• ড্রিপ সেচ ব্যবস্থা ব্যবহার করুন';
      case 'রোগ ও প্রতিকার':
        return '• নিয়মিত পরিদর্শন করুন\n• আক্রান্ত অংশ তাড়াতাড়ি অপসারণ করুন\n• প্রতিরোধমূলক ব্যবস্থা নিন';
      case 'ফসল সংগ্রহ ও সংরক্ষণ':
        return '• সকালের দিকে ফসল সংগ্রহ করুন\n• পাকা ফল নিয়মিত তুলুন\n• সংরক্ষণের জন্য পরিষ্কার পাত্র ব্যবহার করুন';
      default:
        return 'আরও তথ্যের জন্য স্থানীয় কৃষি অফিসারের সাথে যোগাযোগ করুন।';
    }
  }
}
