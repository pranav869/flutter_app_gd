import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:share_plus/share_plus.dart';
import 'video_call_screen.dart';
import 'test_sign_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _roomController = TextEditingController();
  bool _isPatient = true;
  bool _isDeafMode = false;

  String _generateRoomId() {
    return 'telemed-${Uuid().v4().substring(0, 8)}';
  }

  void _shareRoomLink(String roomId) {
    final link = 'Join my video call!\nRoom ID: $roomId\n\nEnter this ID in the TeleMed Sign Language app.';
    Share.share(link);
  }

  void _joinCall() {
    final roomId = _isPatient ? _generateRoomId() : _roomController.text.trim();
    
    if (roomId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a room ID')),
      );
      return;
    }

    if (_isPatient) {
      _shareRoomLink(roomId);
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoCallScreen(
          roomId: roomId,
          isPatient: _isPatient,
          isDeafMode: _isDeafMode,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _roomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TeleMed Sign Language'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 40),
            Icon(
              Icons.video_call,
              size: 100,
              color: Theme.of(context).primaryColor,
            ),
            SizedBox(height: 40),
            Card(
              elevation: 4,
              child: SwitchListTile(
                title: Text(
                  _isPatient ? 'Patient Mode' : 'Doctor Mode',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  _isPatient 
                    ? 'Create room with sign language support'
                    : 'Join existing patient room',
                ),
                value: _isPatient,
                onChanged: (val) => setState(() => _isPatient = val),
              ),
            ),
            SizedBox(height: 12),
            
            // Deaf Mode Toggle (only for patients)
            if (_isPatient)
              Card(
                elevation: 4,
                color: _isDeafMode ? Colors.blue.shade50 : null,
                child: SwitchListTile(
                  title: Text(
                    'Deaf Mode',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    _isDeafMode 
                      ? 'Sign language videos will play automatically'
                      : 'Enable to see sign language for doctor\'s speech',
                  ),
                  value: _isDeafMode,
                  onChanged: (val) => setState(() => _isDeafMode = val),
                  secondary: Icon(
                    _isDeafMode ? Icons.sign_language : Icons.hearing_disabled,
                    color: _isDeafMode ? Colors.blue : Colors.grey,
                    size: 32,
                  ),
                ),
              ),
            
            SizedBox(height: 20),
            if (!_isPatient)
              TextField(
                controller: _roomController,
                decoration: InputDecoration(
                  labelText: 'Enter Room ID',
                  hintText: 'telemed-xxxxxxxx',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.meeting_room),
                ),
              ),
            SizedBox(height: 30),
            
            // Main Join/Create Button
            ElevatedButton.icon(
              onPressed: _joinCall,
              icon: Icon(_isPatient ? Icons.share : Icons.login),
              label: Text(
                _isPatient ? 'Create & Share Room' : 'Join Call',
                style: TextStyle(fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            
            // TEST BUTTON - NEW
            SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TestSignScreen()),
                );
              },
              icon: Icon(Icons.science, color: Colors.purple),
              label: Text(
                'Test Sign Language (No Video Call)',
                style: TextStyle(color: Colors.purple, fontSize: 15),
              ),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: Colors.purple, width: 2),
              ),
            ),
            
            // Deaf Mode Info Box
            if (_isPatient && _isDeafMode) ...[
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade300, width: 2),
                ),
                child: Column(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue.shade800, size: 32),
                    SizedBox(height: 8),
                    Text(
                      'Deaf Mode Active',
                      style: TextStyle(
                        color: Colors.blue.shade800,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Doctor\'s words will appear as sign language videos in bottom-right corner',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
