// pages/info_page.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class InfoPage extends StatefulWidget {
  @override
  _InfoPageState createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  final String videoUrl = "https://youtu.be/EDoi9UAzyyY?si=3rguw1PJSE6QEuN9";

  void _openYoutubeVideo() async {
    final Uri url = Uri.parse(videoUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ভিডিও খুলতে ব্যর্থ হয়েছে।')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        title: const Text(
          'তথ্য',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Info Cards
            _buildInfoCard(
              context,
              'আবহাওয়ার তথ্য',
              'আজকের আবহাওয়া এবং পূর্ভাবাস',
              Icons.wb_sunny,
              Colors.orange,
              "আজকের তাপমাত্রা ৩০°C, হালকা বৃষ্টি সম্ভাবনা।",
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              'বাজারের দাম',
              'বিভিন্ন ফসলের বর্তমান বাজার মূল্য',
              Icons.attach_money,
              Colors.blue,
              "ধান: ৩৫ টাকা/কেজি\nগম: ৪০ টাকা/কেজি\nভুট্টা: ২৮ টাকা/কেজি",
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              'কৃষি পরামর্শ',
              'বিশেষজ্ঞদের কাছ থেকে কৃষি পরামর্শ',
              Icons.psychology,
              Colors.purple,
              "বরবটি চাষে সঠিক সার ও সেচ ব্যবস্থাপনা জরুরি।",
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              'সরকারি নীতিমালা',
              'কৃষি সংক্রান্ত সরকারি নীতি ও সুবিধা',
              Icons.policy,
              Colors.red,
              "কৃষি ঋণ, ভর্তুকি ও বীজ বিতরণ কর্মসূচি চলছে।",
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              'প্রশিক্ষণ কর্মসূচি',
              'কৃষি প্রশিক্ষণ এবং কর্মশালা',
              Icons.school,
              Colors.green,
              "আগামী ১০ অক্টোবর কৃষি প্রশিক্ষণ শুরু হবে।",
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              'গবেষণা ও উন্নয়ন',
              'নতুন কৃষি প্রযুক্তি এবং গবেষণা',
              Icons.science,
              Colors.teal,
              "জলবায়ু সহনশীল নতুন ধানের জাত উদ্ভাবিত হয়েছে।",
            ),
            const SizedBox(height: 20),

            // ✅ YouTube Button Link
            Text(
              "বরবটি চাষের গাইডলাইন ভিডিও",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green[800],
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _openYoutubeVideo,
              icon: const Icon(Icons.video_library),
              label: const Text("ভিডিও দেখুন"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                textStyle:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String title, String subtitle,
      IconData icon, Color color, String details) {
    return InkWell(
      onTap: () {
        // Show popup dialog
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: Text(title,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.green[800])),
              content: Text(
                details,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              actions: [
                TextButton(
                  child: const Text("বন্ধ করুন",
                      style: TextStyle(color: Colors.green)),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            );
          },
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey[400],
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
