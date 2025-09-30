import 'package:flutter/material.dart';
import '../widgets/service_card.dart';
import '../pages/service_details_page.dart'; // Changed to match your actual filename
//import '../pages/faq_page.dart';
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 3, 119, 18),
        elevation: 0,
        automaticallyImplyLeading: false,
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
      "assets/images/beans.png", // ✅ your image path
      fit: BoxFit.cover,
    ),
  ),
),

            SizedBox(width: 8),
            Text(
              'Yardi(বরবটি চাষাবাদ গাইডলাইন)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header + Weather Card Stack
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Header section with image background
                Container(
                  width: double.infinity,
                  height: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      'assets/images/borboti.jpg',
                      width: double.infinity,
                      height: 400,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 200,
                  alignment: Alignment.center,
                  
                ),

                // Weather Card overlapping header
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -50,
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "২৪ সেপ্টেম্বর, ২০২৫ ইং",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "৩২.৩°সে",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue[900],
                                  ),
                                ),
                                Text(
                                  "আর্দ্রতা ৯১%",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                            Icon(
                              Icons.cloud,
                              size: 50,
                              color: Colors.blue[400],
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Icon(Icons.wb_sunny,
                                    color: Colors.orange, size: 30),
                                SizedBox(height: 4),
                                Text("সোম", style: TextStyle(fontSize: 12)),
                                Text("২৬.৫°", style: TextStyle(fontSize: 12)),
                              ],
                            ),
                            Column(
                              children: [
                                Icon(Icons.cloud, color: Colors.blue, size: 30),
                                SizedBox(height: 4),
                                Text("মঙ্গল", style: TextStyle(fontSize: 12)),
                                Text("২৮.৩°", style: TextStyle(fontSize: 12)),
                              ],
                            ),
                            Column(
                              children: [
                                Icon(Icons.water_drop,
                                    color: Colors.teal, size: 30),
                                SizedBox(height: 4),
                                Text("বুধ", style: TextStyle(fontSize: 12)),
                                Text("২৭.০°", style: TextStyle(fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Spacer to prevent overlap
            SizedBox(height: 80),

            // Title
            Center(
              child: Text(
                'আমাদের সেবা সমূহ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            SizedBox(height: 16),

            // Grid of services
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 20,
              childAspectRatio: 1.5,
              children: [
                ServiceCard(
                  title: 'জমি নির্বাচন',
                  icon: Icons.assignment_turned_in,
                  imagePath: "assets/images/field.jpg",
                  color: Colors.green,
                  onTap: () => _navigateToService(context, 'জমি নির্বাচন'),
                ),
                ServiceCard(
                  title: 'জমি চাষ',
                  icon: Icons.agriculture,
                  imagePath: "assets/images/culti.jpg",
                  color: Colors.green,
                  onTap: () => _navigateToService(context, 'জমি চাষ'),
                ),
                ServiceCard(
                  title: 'বীজ নির্বাচন',
                  icon: Icons.eco,
                  imagePath: "assets/images/tree.jpg",
                  color: Colors.green,
                  onTap: () => _navigateToService(context, 'বীজ নির্বাচন'),
                ),
                ServiceCard(
                  title: 'বীজ প্রবৃদ্ধি ও বপন',
                  icon: Icons.grass,
                  imagePath: "assets/images/seed.jpg",
                  color: Colors.green,
                  onTap: () =>
                      _navigateToService(context, 'বীজ প্রবৃদ্ধি ও বপন'),
                ),
                ServiceCard(
                  title: 'চারা রোপণ',
                  icon: Icons.local_florist,
                  imagePath: "assets/images/tree.jpg",
                  color: Colors.green,
                  onTap: () => _navigateToService(context, 'চারা রোপণ'),
                ),
                ServiceCard(
                  title: 'সার ও সেচ ব্যবস্থাপনা',
                  icon: Icons.water_drop,
                 imagePath: "assets/images/seedlings.jpg",
                  color: Colors.green,
                  onTap: () =>
                      _navigateToService(context, 'সার ও সেচ ব্যবস্থাপনা'),
                ),
                ServiceCard(
                  title: 'রোগ ও প্রতিকার',
                  icon: Icons.bug_report,
                  imagePath: "assets/images/bug.jpg",
                  color: Colors.green,
                  onTap: () => _navigateToService(context, 'রোগ ও প্রতিকার'),
                ),
                ServiceCard(
                  title: 'ফসল সংগ্রহ ও সংরক্ষণ',
                  icon: Icons.agriculture,
                  imagePath: "assets/images/harvest.jpg",
                  color: Colors.green,
                  onTap: () =>
                      _navigateToService(context, 'ফসল সংগ্রহ ও সংরক্ষণ'),
                ),
               
              ],
            ),

            SizedBox(height: 30),

            

            

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  
  void _navigateToService(BuildContext context, String serviceName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ServiceDetailPage(
          serviceName: serviceName,
          description: _getBeautifiedDescription(serviceName),
          imagePath: _getImagePathForService(serviceName), // ✅ Pass image path
        ),
      ),
    );
  }

  // ✅ New method to get image path for each service
  String _getImagePathForService(String serviceName) {
    switch (serviceName) {
      case 'জমি নির্বাচন':
        return 'assets/images/land_selection.png';
      case 'জমি চাষ':
        return 'assets/images/land_preparation.png';
      case 'বীজ নির্বাচন':
        return 'assets/images/seed_selection.png';
      case 'বীজ প্রবৃদ্ধি ও বপন':
        return 'assets/images/seed_sowing.png';
      case 'চারা রোপণ':
        return 'assets/images/seedling_planting.png';
      case 'সার ও সেচ ব্যবস্থাপনা':
        return 'assets/images/fertilizer_irrigation.png';
      case 'রোগ ও প্রতিকার':
        return 'assets/images/disease_control.png';
      case 'ফসল সংগ্রহ ও সংরক্ষণ':
        return 'assets/images/harvest_storage.png';
      default:
        return 'assets/images/default_service.png';
    }
  }

  String _getBeautifiedDescription(String serviceName) {
    switch (serviceName) {
      case 'জমি নির্বাচন':
        return '''📍 জমি নির্বাচনের মূলনীতি

🌱 মাটির ধরন
• উঁচু এবং বন্যামুক্ত জমি নির্বাচন করুন
• দোআঁশ বা বেলে দোআঁশ মাটি সবচেয়ে উপযুক্ত
• মাটির পিএইচ ৬.০-৭.৫ এর মধ্যে রাখুন

☀️ পরিবেশগত বিষয়
• পর্যাপ্ত সূর্যালোক পাওয়া যায় এমন স্থান
• প্রাকৃতিক বাতাস চলাচলের সুবিধা
• জলাবদ্ধতা এড়ানো যায় এমন উঁচু জমি

💧 পানি নিষ্কাশন
• দ্রুত পানি নিষ্কাশনের ব্যবস্থা থাকতে হবে
• সেচের জন্য পানির সহজ প্রাপ্যতা
• বর্ষাকালে অতিরিক্ত পানি বের হওয়ার পথ

🌿 মাটির উর্বরতা
• জৈব পদার্থ সমৃদ্ধ মাটি
• মাটিতে প্রয়োজনীয় পুষ্টি উপাদান
• আগের ফসলের অবশিষ্টাংশ মুক্ত জমি''';

      case 'জমি চাষ':
        return '''🚜 জমি প্রস্তুতির ধাপসমূহ

🧹 প্রাথমিক পরিষ্কার
• আগের ফসলের অবশিষ্টাংশ পরিষ্কার করুন
• আগাছা ও ময়লা-আবর্জনা সরান
• পাথর বা অন্যান্য বাধা দূর করুন

⚒️ চাষ দেওয়ার পদ্ধতি
• প্রথমে গভীর চাষ (২০-২৫ সেমি)
• ২-৩ বার ক্রস চাষ দিন
• মই দিয়ে মাটি ঝুরঝুরে করুন
• জমি সমতল করে নিন

🌧️ সেচ ও নিষ্কাশন ব্যবস্থা
• নালা তৈরি করুন পানি নিষ্কাশনের জন্য
• সেচের জন্য উপযুক্ত চ্যানেল তৈরি
• বর্ষার পানি যাতে জমে না থাকে

🌱 সার প্রয়োগ
• জৈব সার মাটিতে ভালোভাবে মিশান
• প্রয়োজনীয় রাসায়নিক সার প্রয়োগ
• শেষ চাষের সময় সার মিশিয়ে দিন''';

      case 'বীজ নির্বাচন':
        return '''🌰 গুণগত বীজের বৈশিষ্ট্য

✨ বীজের মান
• উচ্চ ফলনশীল জাতের বীজ নির্বাচন
• রোগমুক্ত ও স্বাস্থ্যকর বীজ
• অংকুরোদগম ক্ষমতা ৮০% এর উপরে
• বীজের আকার সমান ও পূর্ণ

🔍 বীজ পরীক্ষা
• বীজের বাহ্যিক অবস্থা দেখুন
• ক্ষতিগ্রস্ত বা পচা বীজ বাদ দিন
• ভাঙা বা অসম্পূর্ণ বীজ এড়িয়ে চলুন

🏪 বীজের উৎস
• বিশ্বস্ত সরকারি বীজ সরবরাহকারী
• স্থানীয় কৃষি অফিস থেকে সংগ্রহ
• সার্টিফিকেট সহ বীজ কিনুন

📦 সংরক্ষণ
• ঠান্ডা ও শুষ্ক স্থানে সংরক্ষণ
• বায়ুরোধী পাত্রে রাখুন
• পোকামাকড় থেকে সুরক্ষিত রাখুন''';

      case 'বীজ প্রবৃদ্ধি ও বপন':
        return '''🌱 বীজ প্রস্তুতি ও বপন

💧 বীজ প্রাক-চিকিৎসা
• বীজ ৬-১২ ঘণ্টা পানিতে ভিজিয়ে রাখুন
• ছত্রাকনাশক দিয়ে বীজ শোধন করুন
• হালকা রোদে শুকিয়ে নিন

📏 বপন পদ্ধতি
• সারি থেকে সারির দূরত্ব: ৩০-৪০ সেমি
• গাছ থেকে গাছের দূরত্ব: ২৫-৩০ সেমি
• বীজ বপনের গভীরতা: ২-৩ সেমি

🗓️ বপনের উপযুক্ত সময়
• বর্ষাকাল: জুন-জুলাই মাস
• শীতকাল: অক্টোবর-নভেম্বর মাস
• মাটির তাপমাত্রা ২৫-৩০°সে

🌦️ বপনের পর যত্ন
• হালকা পানি সেচ দিন
• মাটির আর্দ্রতা বজায় রাখুন
• অতিরিক্ত পানি এড়িয়ে চলুন
• ৭-১০ দিনে অঙ্কুরোদগম হবে''';

      case 'চারা রোপণ':
        return '''🌿 চারা রোপণের সঠিক পদ্ধতি

🌱 চারার বয়স ও বৈশিষ্ট্য
• ২০-২৫ দিন বয়সী সুস্থ চারা
• ৩-৪টি পাতাযুক্ত চারা নির্বাচন
• শিকড় সুস্থ ও সবল হতে হবে
• রোগমুক্ত ও দুর্বলতাহীন চারা

⏰ রোপণের উপযুক্ত সময়
• সকাল (৮-১০টা) বা বিকাল (৪-৬টা)
• মেঘলা দিনে রোপণ করা ভালো
• প্রচণ্ড রোদে রোপণ এড়িয়ে চলুন

🕳️ গর্ত প্রস্তুতি
• ৫-৭ সেমি গভীর গর্ত করুন
• গর্তে পানি দিয়ে আর্দ্র করুন
• গর্তে কম্পোস্ট মিশিয়ে দিন

🌧️ রোপণ পরবর্তী যত্ন
• তৎক্ষণাৎ হালকা পানি দিন
• প্রয়োজনে ছায়ার ব্যবস্থা করুন
• ৩-৪ দিন বিশেষ যত্ন নিন
• দুর্বল চারা প্রতিস্থাপন করুন''';

      case 'সার ও সেচ ব্যবস্থাপনা':
        return '''🌾 সুষম সার ব্যবস্থাপনা

🧪 মাটি পরীক্ষা
• বপনের আগে মাটির pH পরীক্ষা করুন
• NPK এর পরিমাণ নির্ধারণ করুন
• জৈব পদার্থের পরিমাণ দেখুন

🌿 জৈব সার প্রয়োগ
• প্রতি শতকে ২-৩ কেজি কম্পোস্ট
• গোবর সার ভালোভাবে পচানো
• জমি তৈরির সময় প্রয়োগ করুন

⚗️ রাসায়নিক সার
• ইউরিয়া: ১২-১৫ গ্রাম/বর্গমিটার
• TSP: ১০-১২ গ্রাম/বর্গমিটার
• MoP: ৮-১০ গ্রাম/বর্গমিটার

💧 সেচ ব্যবস্থাপনা
• নিয়মিত কিন্তু হালকা সেচ
• মাটির আর্দ্রতা ৭০-৮০% রাখুন
• ড্রিপ ইরিগেশন পদ্ধতি উত্তম
• জলাবদ্ধতা অবশ্যই এড়িয়ে চলুন''';

      case 'রোগ ও প্রতিকার':
        return '''🐛 প্রধান রোগ ও প্রতিকার

🍄 ছত্রাকজনিত রোগ
• পাতায় দাগ রোগ (Leaf Spot)
• গোড়া পচা রোগ (Root Rot)  
• পাউডারি মিলডিউ

🦠 ব্যাকটেরিয়াজনিত রোগ
• পাতার ঝলসানো রোগ
• গাছের কাণ্ড পচা

🦟 প্রধান পোকামাকড়
• জাব পোকা (Aphids)
• পাতা খেকো কীড়া
• ফল ছিদ্রকারী পোকা

🛡️ প্রতিরোধমূলক ব্যবস্থা
• রোগমুক্ত বীজ ব্যবহার
• পরিষ্কার চাষাবাদ
• সঠিক দূরত্ব বজায় রাখা
• নিয়মিত পরিদর্শন

💊 চিকিৎসা
• আক্রান্ত অংশ সরিয়ে ফেলুন
• অনুমোদিত ছত্রাকনাশক স্প্রে
• জৈবিক নিয়ন্ত্রণ পদ্ধতি
• নিয়মিত ওষুধ প্রয়োগ''';

      case 'ফসল সংগ্রহ ও সংরক্ষণ':
        return '''🌾 ফসল সংগ্রহের উপযুক্ত সময়

⏰ সংগ্রহের লক্ষণ
• ফল সম্পূর্ণ বিকশিত ও পরিপক্ব
• রঙ পরিবর্তন হয়ে আকর্ষণীয়
• হালকা চাপে নরম লাগে
• গাছের পাতা হালকা হলুদ হয়

🌅 সংগ্রহের সময়
• ভোর বেলা বা সন্ধ্যায় সংগ্রহ
• রোদের তীব্রতা কম থাকাকালীন  
• বৃষ্টির দিন এড়িয়ে চলুন

✂️ সংগ্রহ পদ্ধতি
• তীক্ষ্ণ ছুরি বা কাঁচি ব্যবহার
• গাছের ক্ষতি না করে সংগ্রহ
• নরম ঝুড়ি বা প্লাস্টিক ক্রেট ব্যবহার

🏪 সংরক্ষণ ব্যবস্থা
• ঠান্ডা ও শুষ্ক স্থানে সংরক্ষণ
• বাতাস চলাচলের ব্যবস্থা
• ১০-১৫°সে তাপমাত্রায় সংরক্ষণ
• ৭-১০ দিন পর্যন্ত সংরক্ষণ সম্ভব

📦 বাজারজাতকরণ
• পরিষ্কার ও গ্রেডিং করুন
• উপযুক্ত প্যাকেজিং ব্যবহার
• দ্রুত বাজারে পৌঁছানোর ব্যবস্থা''';

      default:
        return 'এই সেবা সম্পর্কে বিস্তারিত তথ্য পেতে আপনার স্থানীয় কৃষি অফিসারের সাথে যোগাযোগ করুন।';
    }
  }
}