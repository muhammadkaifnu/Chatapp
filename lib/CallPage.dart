import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CallPage extends StatelessWidget {
  final List<CallItem> calls = [
    CallItem(name: "Kaif", time: "Today, 2:30 PM", type: CallType.incoming, image: "images/1.jpeg"),
    CallItem(name: "Adil", time: "Today, 1:15 PM", type: CallType.outgoing, image: "images/2.jpeg"),
    CallItem(name: "Jasmin", time: "Yesterday, 8:20 PM", type: CallType.missed, image: "images/3.jpeg"),
    CallItem(name: "Dravid", time: "Yesterday, 5:45 PM", type: CallType.incoming, image: "images/4.jpeg"),
    CallItem(name: "John", time: "2 days ago", type: CallType.outgoing, image: "images/5.jpeg"),
    CallItem(name: "Sara", time: "3 days ago", type: CallType.missed, image: "images/6.jpeg"),
    CallItem(name: "Frank", time: "4 days ago", type: CallType.incoming, image: "images/7.jpeg"),
    CallItem(name: "Travis", time: "5 days ago", type: CallType.outgoing, image: "images/8.jpeg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF5F7FA),
            Color(0xFFE8EAF6),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Calls",
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      color: Color(0xFF667eea),
                      fontWeight: FontWeight.bold,
                      letterSpacing: -1,
                    ),
                  ),
                  Text(
                    "Recent call history",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.3, end: 0),

            // Call List
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 15),
                itemCount: calls.length,
                itemBuilder: (context, index) {
                  return _buildCallCard(calls[index], index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallCard(CallItem call, int index) {
    Color callColor;
    IconData callIcon;
    
    switch (call.type) {
      case CallType.incoming:
        callColor = Color(0xFF38ef7d);
        callIcon = FontAwesomeIcons.arrowDown;
        break;
      case CallType.outgoing:
        callColor = Color(0xFF667eea);
        callIcon = FontAwesomeIcons.arrowUp;
        break;
      case CallType.missed:
        callColor = Color(0xFFff5858);
        callIcon = FontAwesomeIcons.xmark;
        break;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                // Profile Image
                Stack(
                  children: [
                    Container(
                      height: 55,
                      width: 55,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                        ),
                      ),
                      child: Container(
                        margin: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage(call.image),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 15),
                
                // Call Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        call.name,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3142),
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            callIcon,
                            size: 12,
                            color: callColor,
                          ),
                          SizedBox(width: 6),
                          Text(
                            call.time,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Call Buttons
                Row(
                  children: [
                    InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF667eea).withOpacity(0.3),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          FontAwesomeIcons.video,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Color(0xFF38ef7d).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          FontAwesomeIcons.phone,
                          size: 16,
                          color: Color(0xFF38ef7d),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms, delay: Duration(milliseconds: 50 * index))
        .slideX(begin: -0.1, end: 0);
  }
}

class CallItem {
  final String name;
  final String time;
  final CallType type;
  final String image;

  CallItem({
    required this.name,
    required this.time,
    required this.type,
    required this.image,
  });
}

enum CallType {
  incoming,
  outgoing,
  missed,
}