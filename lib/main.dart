import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

void main() => runApp( DevicePreview(builder: (context)=> const Instagram3DApp()));

class Instagram3DApp extends StatelessWidget {
  const Instagram3DApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      
      theme: ThemeData.dark(),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isAnimated = false;

  @override
  void initState() {
    super.initState();
    // Animation trigger for YouTube Short intro
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() => isAnimated = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          
          // Main Content
          SafeArea(
            child: Column(
              children: [
               SizedBox(height: 20,),
               _buildHeader(),
               SizedBox(height: 30,),
               _buildStatsSection(),
               SizedBox(height: 20,),
               _buildActionButtons(),
               SizedBox(height: 30,),
               Expanded(child: _buildGlassGrid())
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return AnimatedScale(
      scale: isAnimated ? 1.0 : 0.5,
      duration: const Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      child: Column(
        children: [
          Container(
            padding:  EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [Colors.purple, Colors.orange]),
            ),
            child: const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.black,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "@hanan_developer",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1.2),
          ),
          const Text("Flutter & UI/UX Specialist", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _statItem("Posts", "42"),
        _statItem("Followers", "12.5K"),
        _statItem("Following", "180"),
      ],
    );
  }

  Widget _statItem(String label, String count) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _glassButton("Edit Profile", Colors.white12),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _glassButton("Share Profile", Colors.blueAccent.withOpacity(0.3)),
          ),
        ],
      ),
    );
  }

  Widget _glassButton(String text, Color color) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10),
          ),
          alignment: Alignment.center,
          child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  Widget _buildGlassGrid() {
    return AnimatedPadding(
      padding: EdgeInsets.only(top: isAnimated ? 0 : 100),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOutCubic,
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white10),
              image: DecorationImage(
                image: NetworkImage("https://picsum.photos/200/200?random=$index"),
                fit: BoxFit.cover,
                opacity: 0.8,
              ),
            ),
          );
        },
      ),
    );
  }
}