import 'package:flutter/material.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';
import 'dart:async';
import '../services/sign_language_service.dart';
import '../widgets/sign_video_overlay.dart';

class VideoCallScreen extends StatefulWidget {
  final String roomId;
  final bool isPatient;
  final bool isDeafMode;

  VideoCallScreen({
    required this.roomId,
    required this.isPatient,
    required this.isDeafMode,
  });

  @override
  _VideoCallScreenState createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  final _jitsiMeet = JitsiMeet();
  late SignLanguageService _signService;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  Timer? _connectionTimeout;

  @override
  void initState() {
    super.initState();
    _signService = SignLanguageService();
    
    // Set 15 second timeout for connection
    _connectionTimeout = Timer(Duration(seconds: 15), () {
      if (_isLoading) {
        setState(() {
          _hasError = true;
          _errorMessage = 'Connection timeout. Please check your internet connection.';
          _isLoading = false;
        });
      }
    });
    
    _joinMeeting();
  }

  Future<void> _joinMeeting() async {
    try {
      var options = JitsiMeetConferenceOptions(
        room: widget.roomId,
        serverURL: 'https://meet.jit.si',  // Using public Jitsi server
        configOverrides: {
          'startWithAudioMuted': false,
          'startWithVideoMuted': false,
          'enableWelcomePage': false,
          'prejoinPageEnabled': false,  // Skip pre-join page
          'requireDisplayName': false,
          'enableClosePage': false,
        },
        featureFlags: {
          'unsaferoomwarning.enabled': false,
          'prejoinpage.enabled': false,  // Disable pre-join
          'welcomepage.enabled': false,
          'toolbox.alwaysVisible': true,
          'meeting-name.enabled': false,
          'resolution': 360,  // Lower resolution for better connection
        },
        userInfo: JitsiMeetUserInfo(
          displayName: widget.isPatient ? 'Patient' : 'Doctor',
          email: '',
        ),
      );

      var listener = JitsiMeetEventListener(
  conferenceJoined: (url) {
    debugPrint("✅ Conference joined: $url");
    _connectionTimeout?.cancel();
    setState(() {
      _isLoading = false;
      _hasError = false;
    });
  },
  conferenceTerminated: (url, error) {
    debugPrint("❌ Conference terminated: $url, Error: $error");
    Navigator.pop(context);
  },
  conferenceWillJoin: (url) {
    debugPrint("🔄 Conference will join: $url");
  },
  participantJoined: (email, name, role, participantId) {
    debugPrint("👤 Participant joined: $name");
  },
  audioMutedChanged: (muted) {
    debugPrint("🎤 Audio muted: $muted");
  },
  endpointTextMessageReceived: (senderId, message) {
    debugPrint("💬 Message: $message");
    if (widget.isDeafMode) {
      _signService.processText(message);
    }
  },
  screenShareToggled: (participantId, sharing) {
    debugPrint("📺 Screen share: $sharing");
  },
  chatMessageReceived: (senderId, message, isPrivate, timestamp) {
    debugPrint("💬 Chat message: $message");
  },
  chatToggled: (isOpen) => debugPrint("Chat toggled: $isOpen"),
  participantsInfoRetrieved: (participantsInfo) {
    debugPrint("Participants info: $participantsInfo");
  },
  readyToClose: () {
    debugPrint("Ready to close");
    Navigator.pop(context);
  },
);


      await _jitsiMeet.join(options, listener);
      
      // If join succeeds, cancel timeout
      _connectionTimeout?.cancel();
      
    } catch (error) {
      debugPrint("❌ Error joining meeting: $error");
      _connectionTimeout?.cancel();
      setState(() {
        _hasError = true;
        _errorMessage = 'Failed to connect: ${error.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _connectionTimeout?.cancel();
    _signService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show error screen
    if (_hasError) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, color: Colors.red, size: 80),
                SizedBox(height: 20),
                Text(
                  'Connection Failed',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  _errorMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 40),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _hasError = false;
                      _isLoading = true;
                    });
                    _joinMeeting();
                  },
                  icon: Icon(Icons.refresh),
                  label: Text('Retry Connection'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
                SizedBox(height: 15),
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  label: Text('Go Back', style: TextStyle(color: Colors.white)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Show loading screen
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Colors.blue),
              SizedBox(height: 30),
              Text(
                'Connecting to video call...',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              SizedBox(height: 10),
              Text(
                'Room: ${widget.roomId}',
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),
              SizedBox(height: 40),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel', style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Video call is active
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Jitsi meeting view (handled by SDK)
          Container(
            color: Colors.black,
            child: Center(
              child: Text(
                'Video Call Active',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ),
          
          // Sign language overlay
          if (widget.isDeafMode)
            SignVideoOverlay(signService: _signService),
        ],
      ),
    );
  }
}
