import 'package:chatapp/CallPage.dart';
import 'package:chatapp/Chat.dart';
import 'package:chatapp/Pic.dart';
import 'package:chatapp/SettingPage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Homepage extends StatefulWidget {
  @override
  _HomepageState createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with TickerProviderStateMixin {
  int _currentIndex = 0;
  List<bool> statusList = List<bool>.filled(8, false);

  final List<String> listt = [
    "Kaif", "Adil", "Jasmin", "Dravid", "John", "Sara", "Frank", "Travis"
  ];

  final List<Image> img = [
    Image.asset("images/1.jpeg"),
    Image.asset("images/2.jpeg"),
    Image.asset("images/3.jpeg"),
    Image.asset("images/4.jpeg"),
    Image.asset("images/5.jpeg"),
    Image.asset("images/6.jpeg"),
    Image.asset("images/7.jpeg"),
    Image.asset("images/8.jpeg"),
  ];

  final List<String> Msg = [
    "Khahn ho Bhai",
    "Keys Khahn h",
    "Kasa ho Bhai",
    "Hi bro",
    "Project bana diya",
    "FLutter aati h",
    "Mn Ghar Pounch gaya Hoin",
    "Mn jo tumko Book di thi wo wapas kroo"
  ];

  final List<String> Timee = [
    "1:00 PM", "1:01 PM", "1:30 PM", "1:45 PM", "2:00 PM", "2:07 PM", "2:20 PM", "2:30 PM"
  ];

  final List<int> Notify = [2, 1, 3, 4, 1, 2, 5, 10];

  @override
  Widget build(BuildContext context) {
    List<Widget> _pages = [BuildGui(context), CallPage(), SettingPage()];

    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      body: _pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: Color(0xFF667eea),
        buttonBackgroundColor: Color(0xFF764ba2),
        height: 60,
        animationDuration: Duration(milliseconds: 300),
        items: <Widget>[
          Icon(FontAwesomeIcons.message, size: 25, color: Colors.white),
          Icon(FontAwesomeIcons.phone, size: 25, color: Colors.white),
          Icon(FontAwesomeIcons.gear, size: 25, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget BuildGui(BuildContext context) {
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarrr().animate().fadeIn(duration: 600.ms).slideY(begin: -0.3, end: 0),
              
              // Stories/Status Section
              Container(
                height: 110,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  itemCount: listt.length,
                  itemBuilder: (context, index) {
                    return StatusBar(listt[index], img[index], index)
                        .animate()
                        .fadeIn(duration: 400.ms, delay: Duration(milliseconds: 100 * index))
                        .slideX(begin: -0.2, end: 0);
                  },
                ),
              ),
              
              // Chats Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Messages",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3142),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xFF667eea).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        FontAwesomeIcons.sliders,
                        color: Color(0xFF667eea),
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 300.ms),
              
              // Chat List
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 15),
                itemCount: listt.length,
                itemBuilder: (context, index) {
                  return ChatCard(
                    img[index],
                    listt[index],
                    Msg[index],
                    Timee[index],
                    Notify[index],
                    context,
                    statusList[index],
                    index,
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: Duration(milliseconds: 50 * index))
                      .slideX(begin: -0.1, end: 0);
                },
              ),
              
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget AppBarrr() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Convo",
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  color: Color(0xFF667eea),
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),
              Text(
                "Stay connected",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF667eea).withOpacity(0.3),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Icon(
              FontAwesomeIcons.magnifyingGlass,
              size: 20,
              color: Colors.white,
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
            .scale(begin: Offset(1, 1), end: Offset(1.1, 1.1), duration: 1000.ms),
        ],
      ),
    );
  }

  Widget StatusBar(String name, Image img, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 65,
                width: 65,
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF667eea), Color(0xFFf857a6)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF667eea).withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    image: DecorationImage(
                      image: img.image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  height: 18,
                  width: 18,
                  decoration: BoxDecoration(
                    color: Color(0xFF38ef7d),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3142),
            ),
          ),
        ],
      ),
    );
  }

  Widget ChatCard(Image img, String name, String msg, String time, int notify, BuildContext context, bool Status, int index) {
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
          onTap: () {
            setState(() {
              statusList[index] = true;
            });
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Chat(
                  img: img,
                  name: name,
                  status: true,
                ),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                // Profile Image
                Hero(
                  tag: 'profile_$name',
                  child: Stack(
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
                              image: img.image,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: 14,
                          width: 14,
                          decoration: BoxDecoration(
                            color: Color(0xFF38ef7d),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(width: 15),
                
                // Message Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3142),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        msg,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                // Time and Badge
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      time,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                    if (notify > 0) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFf857a6), Color(0xFFff5858)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          notify.toString(),
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                        .scale(begin: Offset(1, 1), end: Offset(1.1, 1.1), duration: 800.ms),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
