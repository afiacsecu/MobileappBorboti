import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this dependency for social media links

class FaqPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 3, 119, 18),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Image.asset(
                  "assets/images/beans.png", // Your existing image
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.eco, color: Colors.green, size: 20);
                  },
                ),
              ),
            ),
            SizedBox(width: 8),
            Text(
              'বরবটি চাষাবাদ FAQ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Page Title
                  Text(
                    'কৃষকের ডিজিটাল সহায়তা',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  
                  SizedBox(height: 30),
                  
                  // FAQ Items related to বরবটি চাষ
                  FaqItem(
                    question: 'বরবটি চাষের জন্য কী ধরনের মাটি উপযুক্ত?',
                    answer: 'বরবটি চাষের জন্য দোআঁশ বা বেলে দোআঁশ মাটি সবচেয়ে উপযুক্ত। মাটির pH ৬.০-৭.৫ এর মধ্যে থাকা উচিত। জমি উঁচু ও বন্যামুক্ত হতে হবে এবং পানি নিষ্কাশনের সুবিধা থাকতে হবে।',
                  ),
                  
                  SizedBox(height: 16),
                  
                  FaqItem(
                    question: 'বরবটির বীজ কখন বপন করা উচিত?',
                    answer: 'বরবটি সারা বছর চাষ করা যায়। তবে বর্ষাকালে (জুন-জুলাই) এবং শীতকালে (অক্টোবর-নভেম্বর) বপন করা সবচেয়ে ভালো। মাটির তাপমাত্রা ২৫-৩০ ডিগ্রি সেলসিয়াস থাকলে বীজ ভালো অঙ্কুরিত হয়।',
                  ),
                  
                  SizedBox(height: 16),
                  
                  FaqItem(
                    question: 'বরবটি গাছে পোকামাকড়ের আক্রমণ হলে কী করব?',
                    answer: 'জাব পোকা, ফল ছিদ্রকারী পোকা এবং পাতা খেকো কীড়া বরবটির প্রধান শত্রু। নিয়মিত পরিদর্শন করুন, আক্রান্ত অংশ সরিয়ে ফেলুন এবং প্রয়োজনে অনুমোদিত কীটনাশক ব্যবহার করুন। জৈবিক পদ্ধতিতে নিয়ন্ত্রণ করা সবচেয়ে ভালো।',
                  ),
                  
                  SizedBox(height: 16),
                  
                  FaqItem(
                    question: 'বরবটি গাছে কত দিন পর ফল আসে?',
                    answer: 'বীজ বপনের ৪৫-৬০ দিন পর বরবটি গাছে ফুল আসে এবং ৬০-৭৫ দিন পর ফল সংগ্রহ করা যায়। নিয়মিত যত্ন নিলে একটি গাছ থেকে ৩-৪ মাস পর্যন্ত ফল পাওয়া যায়।',
                  ),
                  
                  SizedBox(height: 16),
                  
                  FaqItem(
                    question: 'বরবটি চাষে কী পরিমাণ সার দিতে হয়?',
                    answer: 'প্রতি শতাংশে গোবর ৪০-৫০ কেজি, ইউরিয়া ৬০০-৮০০ গ্রাম, টিএসপি ৪০০-৫০০ গ্রাম এবং এমওপি ৩০০-৪০০ গ্রাম প্রয়োগ করুন। গোবর ও টিএসপি জমি তৈরির সময়, ইউরিয়া ও এমওপি কয়েক কিস্তিতে দিন।',
                  ),
                  
                  SizedBox(height: 16),
                  
                  FaqItem(
                    question: 'কত দূরত্বে বরবটির বীজ বপন করব?',
                    answer: 'সারি থেকে সারির দূরত্ব ৩০-৪০ সেমি এবং গাছ থেকে গাছের দূরত্ব ২৫-৩০ সেমি রাখুন। বীজ ২-৩ সেমি গভীরে বপন করুন। প্রতি গর্তে ২-৩টি বীজ দিয়ে পরে সবচেয়ে ভালো চারাটি রেখে বাকিগুলো তুলে ফেলুন।',
                  ),
                  
                  SizedBox(height: 40),
                  
                  // Emergency contacts section (from your existing HomePage)
                  Text(
                    'জরুরি যোগাযোগ',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Social Media Section
                  Center(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SocialMediaButton(
                              icon: Icons.play_arrow,
                              color: Colors.red,
                              onTap: () => _launchURL('https://youtube.com'),
                            ),
                            SizedBox(width: 20),
                            SocialMediaButton(
                              icon: Icons.facebook,
                              color: Colors.blue,
                              onTap: () => _launchURL('https://facebook.com'),
                            ),
                            SizedBox(width: 20),
                            SocialMediaButton(
                              icon: Icons.message,
                              color: Colors.purple,
                              onTap: () => _launchURL('https://messenger.com'),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        
                        // Emergency contacts
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.orange[50],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.orange[200]!),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.phone, color: Colors.orange),
                                  SizedBox(width: 8),
                                  Text(
                                    'কৃষি হেল্পলাইন: ১৬১২৭',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange[800],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                '২৪ ঘণ্টা বিনামূল্যে কৃষি পরামর্শ',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.orange[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        SizedBox(height: 16),
                        
                        Text(
                          'কৃষি মন্ত্রণালয়, বাংলাদেশ সরকার',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
          
          // Call Button
          Container(
            margin: EdgeInsets.all(20),
            child: FloatingActionButton(
              onPressed: () => _makePhoneCall('tel:16127'), // Agriculture helpline
              backgroundColor: const Color.fromARGB(255, 3, 119, 18),
              child: Icon(Icons.call, color: Colors.white, size: 30),
            ),
          ),
        ],
      ),
    );
  }
  
  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    }
  }
  
  void _makePhoneCall(String phoneNumber) async {
    if (await canLaunch(phoneNumber)) {
      await launch(phoneNumber);
    }
  }
}

class FaqItem extends StatefulWidget {
  final String question;
  final String answer;
  
  const FaqItem({
    Key? key,
    required this.question,
    required this.answer,
  }) : super(key: key);
  
  @override
  _FaqItemState createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  bool _isExpanded = false;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.question,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Icon(
                    _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.grey[600],
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Container(
              padding: EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Text(
                widget.answer,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SocialMediaButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  
  const SocialMediaButton({
    Key? key,
    required this.icon,
    required this.color,
    required this.onTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 30,
        ),
      ),
    );
  }
}