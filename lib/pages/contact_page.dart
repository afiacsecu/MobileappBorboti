
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        title: Text(
          'যোগাযোগ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContactCard(
              'কৃষি তথ্য সেবা',
              '২৪ ঘন্টা কৃষি তথ্য সেবা',
              '16123',
              Icons.info,
              Colors.blue,
              context,
            ),
            SizedBox(height: 12),
            _buildContactCard(
              'জরুরি কৃষি সহায়তা',
              'জরুরি কৃষি সমস্যার সমাধান',
              '999',
              Icons.local_hospital,
              Colors.red,
              context,
            ),
            SizedBox(height: 12),
            _buildContactCard(
              'উপজেলা কৃষি অফিস',
              'স্থানীয় কৃষি কর্মকর্তা',
              '01700000000',
              Icons.location_on,
              Colors.green,
              context,
            ),
            SizedBox(height: 12),
            _buildContactCard(
              'কৃষি গবেষণা ইনস্টিটিউট',
              'কৃষি গবেষণা ও পরামর্শ',
              '02-9252369',
              Icons.school,
              Colors.orange,
              context,
            ),
            SizedBox(height: 12),
            _buildContactCard(
              'কৃষি সম্প্রসারণ অধিদপ্তর',
              'কৃষি উন্নয়ন ও সহায়তা',
              '02-9144001',
              Icons.business,
              Colors.purple,
              context,
            ),
            SizedBox(height: 12),
            _buildContactCard(
              'বীজ প্রত্যয়ন এজেন্সি',
              'মানসম্পন্ন বীজ সংক্রান্ত তথ্য',
              '02-9121402',
              Icons.eco,
              Colors.teal,
              context,
            ),
            
            SizedBox(height: 24),
            
            // Contact Form Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'আমাদের সাথে যোগাযোগ করুন',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'আপনার নাম',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'ফোন নম্বর',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  SizedBox(height: 12),
                  TextField(
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: 'আপনার বার্তা',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.message),
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('বার্তা পাঠানো হয়েছে!')),
                        );
                      },
                      child: Text('বার্তা পাঠান'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15),
                        textStyle: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(
    String title,
    String subtitle,
    String number,
    IconData icon,
    Color color,
    BuildContext context,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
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
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: number));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('নম্বর কপি হয়েছে: $number')),
                    );
                  },
                  child: Text(
                    number,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.green[600],
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              // Simulate phone call
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('কল করা হচ্ছে: $number')),
              );
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.phone,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}