import 'dart:collection';
import 'package:flutter/material.dart';

class SignLanguageService extends ChangeNotifier {
  final Queue<String> _videoQueue = Queue();
  String? _currentVideo;
  bool _isPlaying = false;

  // Complete vocabulary - ALL words including question words, verbs, medical terms
  final Map<String, String> _signVideos = {
    // Question words and pronouns
    'do': 'assets/signs/do.mp4',
    'does': 'assets/signs/do.mp4',
    'did': 'assets/signs/do.mp4',
    'you': 'assets/signs/you.mp4',
    'your': 'assets/signs/you.mp4',
    'yours': 'assets/signs/you.mp4',
    'i': 'assets/signs/i.mp4',
    'my': 'assets/signs/i.mp4',
    'me': 'assets/signs/i.mp4',
    'we': 'assets/signs/we.mp4',
    'us': 'assets/signs/we.mp4',
    'our': 'assets/signs/we.mp4',
    'have': 'assets/signs/have.mp4',
    'has': 'assets/signs/have.mp4',
    'had': 'assets/signs/have.mp4',
    'what': 'assets/signs/what.mp4',
    'where': 'assets/signs/where.mp4',
    'when': 'assets/signs/when.mp4',
    'how': 'assets/signs/how.mp4',
    'why': 'assets/signs/why.mp4',
    'who': 'assets/signs/who.mp4',
    'which': 'assets/signs/which.mp4',
    
    // Common verbs
    'is': 'assets/signs/is.mp4',
    'are': 'assets/signs/are.mp4',
    'am': 'assets/signs/is.mp4',
    'was': 'assets/signs/is.mp4',
    'were': 'assets/signs/are.mp4',
    'be': 'assets/signs/is.mp4',
    'been': 'assets/signs/is.mp4',
    'feel': 'assets/signs/feel.mp4',
    'feeling': 'assets/signs/feel.mp4',
    'felt': 'assets/signs/feel.mp4',
    'take': 'assets/signs/take.mp4',
    'taking': 'assets/signs/take.mp4',
    'took': 'assets/signs/take.mp4',
    'need': 'assets/signs/need.mp4',
    'needed': 'assets/signs/need.mp4',
    'want': 'assets/signs/want.mp4',
    'wanted': 'assets/signs/want.mp4',
    'can': 'assets/signs/can.mp4',
    'cannot': 'assets/signs/can.mp4',
    'will': 'assets/signs/will.mp4',
    'should': 'assets/signs/should.mp4',
    'must': 'assets/signs/must.mp4',
    'go': 'assets/signs/go.mp4',
    'going': 'assets/signs/go.mp4',
    'come': 'assets/signs/come.mp4',
    'coming': 'assets/signs/come.mp4',
    'get': 'assets/signs/get.mp4',
    'getting': 'assets/signs/get.mp4',
    'see': 'assets/signs/see.mp4',
    'seeing': 'assets/signs/see.mp4',
    'know': 'assets/signs/know.mp4',
    'understand': 'assets/signs/understand.mp4',
    
    // Body parts
    'chest': 'assets/signs/chest.mp4',
    'pain': 'assets/signs/pain.mp4',
    'head': 'assets/signs/head.mp4',
    'stomach': 'assets/signs/stomach.mp4',
    'abdomen': 'assets/signs/stomach.mp4',
    'belly': 'assets/signs/stomach.mp4',
    'throat': 'assets/signs/throat.mp4',
    'neck': 'assets/signs/neck.mp4',
    'back': 'assets/signs/back.mp4',
    'shoulder': 'assets/signs/shoulder.mp4',
    'arm': 'assets/signs/arm.mp4',
    'arms': 'assets/signs/arm.mp4',
    'hand': 'assets/signs/hand.mp4',
    'hands': 'assets/signs/hand.mp4',
    'leg': 'assets/signs/leg.mp4',
    'legs': 'assets/signs/leg.mp4',
    'foot': 'assets/signs/foot.mp4',
    'feet': 'assets/signs/foot.mp4',
    'heart': 'assets/signs/heart.mp4',
    'lung': 'assets/signs/lung.mp4',
    'lungs': 'assets/signs/lung.mp4',
    'kidney': 'assets/signs/kidney.mp4',
    'kidneys': 'assets/signs/kidney.mp4',
    'liver': 'assets/signs/liver.mp4',
    'eye': 'assets/signs/eye.mp4',
    'eyes': 'assets/signs/eye.mp4',
    'ear': 'assets/signs/ear.mp4',
    'ears': 'assets/signs/ear.mp4',
    'nose': 'assets/signs/nose.mp4',
    'mouth': 'assets/signs/mouth.mp4',
    'tooth': 'assets/signs/tooth.mp4',
    'teeth': 'assets/signs/tooth.mp4',
    'face': 'assets/signs/face.mp4',
    'skin': 'assets/signs/skin.mp4',
    'bone': 'assets/signs/bone.mp4',
    'bones': 'assets/signs/bone.mp4',
    'muscle': 'assets/signs/muscle.mp4',
    
    // Symptoms
    'hurt': 'assets/signs/pain.mp4',
    'hurting': 'assets/signs/pain.mp4',
    'ache': 'assets/signs/pain.mp4',
    'aching': 'assets/signs/pain.mp4',
    'sore': 'assets/signs/pain.mp4',
    'fever': 'assets/signs/fever.mp4',
    'temperature': 'assets/signs/fever.mp4',
    'hot': 'assets/signs/fever.mp4',
    'headache': 'assets/signs/headache.mp4',
    'cough': 'assets/signs/cough.mp4',
    'coughing': 'assets/signs/cough.mp4',
    'cold': 'assets/signs/cold.mp4',
    'flu': 'assets/signs/cold.mp4',
    'dizzy': 'assets/signs/dizzy.mp4',
    'sick': 'assets/signs/sick.mp4',
    'illness': 'assets/signs/sick.mp4',
    'tired': 'assets/signs/tired.mp4',
    'weak': 'assets/signs/weak.mp4',
    'weakness': 'assets/signs/weak.mp4',
    'nausea': 'assets/signs/nausea.mp4',
    'vomit': 'assets/signs/vomit.mp4',
    'vomiting': 'assets/signs/vomit.mp4',
    'swelling': 'assets/signs/swelling.mp4',
    'swollen': 'assets/signs/swelling.mp4',
    'bleeding': 'assets/signs/bleeding.mp4',
    'bleed': 'assets/signs/bleeding.mp4',
    'infection': 'assets/signs/infection.mp4',
    'infected': 'assets/signs/infection.mp4',
    
    // Medical terms
    'medicine': 'assets/signs/medicine.mp4',
    'medication': 'assets/signs/medicine.mp4',
    'drug': 'assets/signs/medicine.mp4',
    'drugs': 'assets/signs/medicine.mp4',
    'prescription': 'assets/signs/prescription.mp4',
    'tablet': 'assets/signs/tablet.mp4',
    'tablets': 'assets/signs/tablet.mp4',
    'pill': 'assets/signs/tablet.mp4',
    'pills': 'assets/signs/tablet.mp4',
    'capsule': 'assets/signs/tablet.mp4',
    'capsules': 'assets/signs/tablet.mp4',
    'dose': 'assets/signs/dose.mp4',
    'dosage': 'assets/signs/dose.mp4',
    'doctor': 'assets/signs/doctor.mp4',
    'physician': 'assets/signs/doctor.mp4',
    'nurse': 'assets/signs/nurse.mp4',
    'hospital': 'assets/signs/hospital.mp4',
    'clinic': 'assets/signs/hospital.mp4',
    'pharmacy': 'assets/signs/pharmacy.mp4',
    'pharmacist': 'assets/signs/pharmacy.mp4',
    'test': 'assets/signs/test.mp4',
    'tests': 'assets/signs/test.mp4',
    'testing': 'assets/signs/test.mp4',
    'examination': 'assets/signs/test.mp4',
    'exam': 'assets/signs/test.mp4',
    'checkup': 'assets/signs/test.mp4',
    'scan': 'assets/signs/scan.mp4',
    'scanning': 'assets/signs/scan.mp4',
    'xray': 'assets/signs/xray.mp4',
    'blood': 'assets/signs/blood.mp4',
    'injection': 'assets/signs/injection.mp4',
    'shot': 'assets/signs/injection.mp4',
    'vaccine': 'assets/signs/injection.mp4',
    'vaccination': 'assets/signs/injection.mp4',
    'surgery': 'assets/signs/surgery.mp4',
    'operation': 'assets/signs/surgery.mp4',
    'appointment': 'assets/signs/appointment.mp4',
    'emergency': 'assets/signs/emergency.mp4',
    'urgent': 'assets/signs/emergency.mp4',
    'ambulance': 'assets/signs/ambulance.mp4',
    
    // Instructions and actions
    'swallow': 'assets/signs/swallow.mp4',
    'eat': 'assets/signs/eat.mp4',
    'eating': 'assets/signs/eat.mp4',
    'drink': 'assets/signs/drink.mp4',
    'drinking': 'assets/signs/drink.mp4',
    'water': 'assets/signs/water.mp4',
    'food': 'assets/signs/food.mp4',
    'rest': 'assets/signs/rest.mp4',
    'resting': 'assets/signs/rest.mp4',
    'sleep': 'assets/signs/sleep.mp4',
    'sleeping': 'assets/signs/sleep.mp4',
    'exercise': 'assets/signs/exercise.mp4',
    'walk': 'assets/signs/walk.mp4',
    'walking': 'assets/signs/walk.mp4',
    'sit': 'assets/signs/sit.mp4',
    'sitting': 'assets/signs/sit.mp4',
    'stand': 'assets/signs/stand.mp4',
    'standing': 'assets/signs/stand.mp4',
    'lie': 'assets/signs/lie.mp4',
    'lying': 'assets/signs/lie.mp4',
    
    // Time references
    'morning': 'assets/signs/morning.mp4',
    'afternoon': 'assets/signs/afternoon.mp4',
    'evening': 'assets/signs/evening.mp4',
    'night': 'assets/signs/night.mp4',
    'day': 'assets/signs/day.mp4',
    'daily': 'assets/signs/day.mp4',
    'today': 'assets/signs/today.mp4',
    'tonight': 'assets/signs/night.mp4',
    'tomorrow': 'assets/signs/tomorrow.mp4',
    'yesterday': 'assets/signs/yesterday.mp4',
    'week': 'assets/signs/week.mp4',
    'weekly': 'assets/signs/week.mp4',
    'month': 'assets/signs/month.mp4',
    'monthly': 'assets/signs/month.mp4',
    'year': 'assets/signs/year.mp4',
    'hour': 'assets/signs/hour.mp4',
    'hours': 'assets/signs/hour.mp4',
    'minute': 'assets/signs/minute.mp4',
    'minutes': 'assets/signs/minute.mp4',
    'time': 'assets/signs/time.mp4',
    'now': 'assets/signs/now.mp4',
    'later': 'assets/signs/later.mp4',
    'soon': 'assets/signs/soon.mp4',
    'before': 'assets/signs/before.mp4',
    'after': 'assets/signs/after.mp4',
    
    // Numbers
    'one': 'assets/signs/one.mp4',
    'two': 'assets/signs/two.mp4',
    'three': 'assets/signs/three.mp4',
    'four': 'assets/signs/four.mp4',
    'five': 'assets/signs/five.mp4',
    'six': 'assets/signs/six.mp4',
    'seven': 'assets/signs/seven.mp4',
    'eight': 'assets/signs/eight.mp4',
    'nine': 'assets/signs/nine.mp4',
    'ten': 'assets/signs/ten.mp4',
    'once': 'assets/signs/one.mp4',
    'twice': 'assets/signs/two.mp4',
    'first': 'assets/signs/one.mp4',
    'second': 'assets/signs/two.mp4',
    'third': 'assets/signs/three.mp4',
    
    // Common words and phrases
    'yes': 'assets/signs/yes.mp4',
    'no': 'assets/signs/no.mp4',
    'ok': 'assets/signs/ok.mp4',
    'okay': 'assets/signs/ok.mp4',
    'alright': 'assets/signs/ok.mp4',
    'please': 'assets/signs/please.mp4',
    'thank': 'assets/signs/thank.mp4',
    'thanks': 'assets/signs/thank.mp4',
    'sorry': 'assets/signs/sorry.mp4',
    'excuse': 'assets/signs/sorry.mp4',
    'help': 'assets/signs/help.mp4',
    'good': 'assets/signs/good.mp4',
    'fine': 'assets/signs/good.mp4',
    'well': 'assets/signs/good.mp4',
    'bad': 'assets/signs/bad.mp4',
    'better': 'assets/signs/better.mp4',
    'worse': 'assets/signs/worse.mp4',
    'best': 'assets/signs/good.mp4',
    'worst': 'assets/signs/bad.mp4',
    'more': 'assets/signs/more.mp4',
    'less': 'assets/signs/less.mp4',
    'much': 'assets/signs/more.mp4',
    'many': 'assets/signs/more.mp4',
    'little': 'assets/signs/less.mp4',
    'few': 'assets/signs/less.mp4',
    'all': 'assets/signs/all.mp4',
    'some': 'assets/signs/some.mp4',
    'any': 'assets/signs/any.mp4',
    'none': 'assets/signs/none.mp4',
    'every': 'assets/signs/every.mp4',
    'each': 'assets/signs/every.mp4',
    
    // Prepositions and articles
    'for': 'assets/signs/for.mp4',
    'with': 'assets/signs/with.mp4',
    'without': 'assets/signs/without.mp4',
    'from': 'assets/signs/from.mp4',
    'to': 'assets/signs/to.mp4',
    'in': 'assets/signs/in.mp4',
    'on': 'assets/signs/on.mp4',
    'at': 'assets/signs/at.mp4',
    'by': 'assets/signs/by.mp4',
    'about': 'assets/signs/about.mp4',
    'the': 'assets/signs/the.mp4',
    'a': 'assets/signs/a.mp4',
    'an': 'assets/signs/a.mp4',
    
    // Conjunctions
    'and': 'assets/signs/and.mp4',
    'or': 'assets/signs/or.mp4',
    'but': 'assets/signs/but.mp4',
    'if': 'assets/signs/if.mp4',
    'then': 'assets/signs/then.mp4',
    'because': 'assets/signs/because.mp4',
    'so': 'assets/signs/so.mp4',
  };

  // Empty stop words - we want ALL words to show
  final Set<String> _stopWords = {};

  void processText(String text) {
    // Tokenize and clean text - keep ALL words in order
    final words = text.toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty && !_stopWords.contains(word))
        .toList();

    print("🎯 Processing words IN ORDER: $words");

    // Queue videos for matched words in exact order
    int matchedCount = 0;
    List<String> missingWords = [];
    
    for (var word in words) {
      if (_signVideos.containsKey(word)) {
        _videoQueue.add(_signVideos[word]!);
        matchedCount++;
        print("✅ Queued [$matchedCount]: '$word' → ${_signVideos[word]}");
      } else {
        missingWords.add(word);
        print("❌ Missing video for: '$word'");
      }
    }

    print("📊 Matched $matchedCount of ${words.length} words");
    if (missingWords.isNotEmpty) {
      print("⚠️ Missing videos for: ${missingWords.join(', ')}");
    }
    print("📹 Video queue: ${_videoQueue.length} videos waiting to play");

    // Start playing if not already playing
    if (!_isPlaying && _videoQueue.isNotEmpty) {
      _playNext();
    }
  }

  void _playNext() {
    if (_videoQueue.isEmpty) {
      _isPlaying = false;
      _currentVideo = null;
      notifyListeners();
      print("⏹️ All videos completed!");
      return;
    }

    _isPlaying = true;
    _currentVideo = _videoQueue.removeFirst();
    print("▶️ Now playing: $_currentVideo (${_videoQueue.length} videos remaining)");
    notifyListeners();
  }

  void onVideoComplete() {
    print("✔️ Video finished, playing next...");
    _playNext();
  }

  String? get currentVideo => _currentVideo;
  bool get isPlaying => _isPlaying;
  int get queueLength => _videoQueue.length;

  @override
  void dispose() {
    _videoQueue.clear();
    super.dispose();
  }
}
