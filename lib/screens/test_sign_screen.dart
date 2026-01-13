import 'package:flutter/material.dart';
import '../services/sign_language_service.dart';
import '../widgets/sign_video_overlay.dart';

class TestSignScreen extends StatefulWidget {
  @override
  _TestSignScreenState createState() => _TestSignScreenState();
}

class _TestSignScreenState extends State<TestSignScreen> {
  late SignLanguageService _signService;
  final _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _signService = SignLanguageService();
  }

  @override
  void dispose() {
    _signService.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test Sign Language'),
        backgroundColor: Colors.purple,
      ),
      body: Stack(
        children: [
          // Main content
          Container(
            color: Colors.grey.shade900,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20),
                  Text(
                    'Sign Language Video Tester',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Videos will play in bottom-right corner',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30),
                  TextField(
                    controller: _textController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Enter text to convert to sign language',
                      labelStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.purple, width: 2),
                      ),
                      hintText: 'e.g., do you have chest pain',
                      hintStyle: TextStyle(color: Colors.white38),
                    ),
                    maxLines: 3,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      String text = _textController.text.trim();
                      if (text.isNotEmpty) {
                        debugPrint("🧪 Testing: $text");
                        _signService.processText(text);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please enter some text')),
                        );
                      }
                    },
                    icon: Icon(Icons.play_arrow, size: 28),
                    label: Text('Play Sign Videos', style: TextStyle(fontSize: 18)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'Quick Test Sentences:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildQuickTestButton('do you have chest pain'),
                  _buildQuickTestButton('take medicine for fever'),
                  _buildQuickTestButton('rest and drink water'),
                  _buildQuickTestButton('how do you feel'),
                  _buildQuickTestButton('yes i am feeling better'),
                ],
              ),
            ),
          ),
          
          // Sign video overlay (same as video call screen)
          SignVideoOverlay(signService: _signService),
        ],
      ),
    );
  }

  Widget _buildQuickTestButton(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: OutlinedButton(
        onPressed: () {
          _textController.text = text;
          debugPrint("🧪 Quick test: $text");
          _signService.processText(text);
        },
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 15),
        ),
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(color: Colors.purple.shade300, width: 2),
        ),
      ),
    );
  }
}
