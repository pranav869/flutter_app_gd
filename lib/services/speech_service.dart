import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechService {
  late stt.SpeechToText _speech;
  bool _isInitialized = false;
  Function(String)? _onTranscription;

  Future<bool> initialize() async {
    _speech = stt.SpeechToText();
    _isInitialized = await _speech.initialize(
      onStatus: (status) => print('Speech status: $status'),
      onError: (error) => print('Speech error: $error'),
    );
    return _isInitialized;
  }

  void startListening(Function(String) onTranscription) {
    if (!_isInitialized) {
      print("Speech service not initialized");
      return;
    }
    
    _onTranscription = onTranscription;
    
    _speech.listen(
      onResult: (result) {
        if (result.finalResult) {
          print("Final result: ${result.recognizedWords}");
          _onTranscription?.call(result.recognizedWords);
        }
      },
      listenFor: Duration(seconds: 30),
      pauseFor: Duration(seconds: 3),
      partialResults: false,
      listenMode: stt.ListenMode.confirmation,
      cancelOnError: false,
      onSoundLevelChange: (level) {
        // Optional: handle sound level changes
      },
    );
  }

  void stopListening() {
    if (_isInitialized) {
      _speech.stop();
    }
  }

  void dispose() {
    if (_isInitialized) {
      _speech.cancel();
    }
  }

  bool get isListening => _speech.isListening;
  bool get isAvailable => _isInitialized;
}
