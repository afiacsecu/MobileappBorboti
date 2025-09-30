import 'package:flutter/material.dart';

class ServiceCard extends StatefulWidget {
  final String title;
  final IconData? icon;
  final String? imagePath;
  final Color color; // This will be used for icon color
  final VoidCallback onTap;

  const ServiceCard({
    Key? key,
    required this.title,
    this.icon,
    this.imagePath,
    required this.color,
    required this.onTap,
  }) : super(key: key);

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          _isHovering = true;
        });
      },
      onExit: (_) {
        setState(() {
          _isHovering = false;
        });
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _isHovering ? Colors.green : Colors.blue[30],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.imagePath != null)
                Image.asset(
                  widget.imagePath!,
                  width: 100,
                  height: 100,
                )
              else if (widget.icon != null)
                Icon(
                  widget.icon,
                  color: widget.color,
                  size: 40,
                ),
              SizedBox(height: 8),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _isHovering ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
