import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:string_similarity/string_similarity.dart';


// import 'dart:convert';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// // // Define a model or a simple map type for parking details
// class ParkingSpace {
//   final String type;
//   final String name;
//   final String city;
//   final int available;
//   final double distanceKm;
//
//   ParkingSpace({
//     required this.type,
//     required this.name,
//     required this.city,
//     required this.available,
//     required this.distanceKm,
//   });
// }
//
//
// class ParkingspaceDetails extends StatefulWidget {
//   final ParkingSpace parkingSpace;
//   final String selectedLang; // add this
//
//   const ParkingspaceDetails({
//     super.key,
//     required this.parkingSpace,
//     required this.selectedLang,
//   });
//
//   @override
//   State<ParkingspaceDetails> createState() => _ParkingspaceDetailsState();
// }
//
// class _ParkingspaceDetailsState extends State<ParkingspaceDetails> {
//   String? translatedType;
//   String? translatedName;
//   String? translatedCity;
//   bool _isTranslating = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _translateFields();
//   }
//
//   Future<void> _translateFields() async {
//     if (widget.selectedLang == "en") {
//       // No translation needed
//       setState(() {
//         translatedType = widget.parkingSpace.type;
//         translatedName = widget.parkingSpace.name;
//         translatedCity = widget.parkingSpace.city;
//       });
//       return;
//     }
//
//     setState(() => _isTranslating = true);
//
//     // Call your translation API here
//     final type = await _translateText(widget.parkingSpace.type, widget.selectedLang);
//     final name = await _translateText(widget.parkingSpace.name, widget.selectedLang);
//     final city = await _translateText(widget.parkingSpace.city, widget.selectedLang);
//
//     setState(() {
//       translatedType = type;
//       translatedName = name;
//       translatedCity = city;
//       _isTranslating = false;
//     });
//   }
//
//   Future<String> _translateText(String text, String lang) async {
//     try {
//       final response = await http.post(
//         Uri.parse("http://122.166.241.93:5100/translate"),
//         headers: {"Content-Type": "application/json", "Accept": "application/json"},
//         body: jsonEncode({"text": text, "targetLang": lang}),
//       );
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         return data["pipelineResponse"]?[0]?["output"]?[0]?["target"] ?? text;
//       } else {
//         return text;
//       }
//     } catch (e) {
//       return text;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(translatedName ?? widget.parkingSpace.name),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: _isTranslating
//             ? const Center(child: CircularProgressIndicator())
//             : Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               translatedType ?? widget.parkingSpace.type,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(translatedCity ?? widget.parkingSpace.city),
//             const SizedBox(height: 8),
//             Text(' ${widget.parkingSpace.available} slots'),
//             const SizedBox(height: 8),
//             Text(' ${widget.parkingSpace.distanceKm.toStringAsFixed(2)} km'),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

//
// class ParkingspaceDetails extends StatelessWidget {
//   final ParkingSpace parkingSpace;
//
//   const ParkingspaceDetails({super.key, required this.parkingSpace});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(parkingSpace.name),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               parkingSpace.type,
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Text(parkingSpace.city),
//             SizedBox(height: 8),
//             Text('Available Spaces: ${parkingSpace.available}'),
//             SizedBox(height: 8),
//             Text('Distance: ${parkingSpace.distanceKm.toStringAsFixed(2)} km'),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';

// ParkingSpace model remains the same
class ParkingSpace {
  final String type;
  final String name;
  final String city;
  final int available;
  final double distanceKm;

  ParkingSpace({
    required this.type,
    required this.name,
    required this.city,
    required this.available,
    required this.distanceKm,
  });
}

class ParkingspaceDetails extends StatefulWidget {
  final ParkingSpace parkingSpace;
  final String selectedLang;

  const ParkingspaceDetails({
    super.key,
    required this.parkingSpace,
    required this.selectedLang,
  });

  @override
  State<ParkingspaceDetails> createState() => _ParkingspaceDetailsState();
}

class _ParkingspaceDetailsState extends State<ParkingspaceDetails> {
  String? translatedType;
  String? translatedName;
  String? translatedCity;
  bool _isTranslating = false;

  AudioPlayer? _ttsPlayer;
  bool _isSpeaking = false;

  @override
  void initState() {
    super.initState();
    _translateFields();
  }

  Future<void> _translateFields() async {
    if (widget.selectedLang == "en") {
      setState(() {
        translatedType = widget.parkingSpace.type;
        translatedName = widget.parkingSpace.name;
        translatedCity = widget.parkingSpace.city;
      });
      return;
    }

    setState(() => _isTranslating = true);

    final type = await _translateText(widget.parkingSpace.type, widget.selectedLang);
    final name = await _translateText(widget.parkingSpace.name, widget.selectedLang);
    final city = await _translateText(widget.parkingSpace.city, widget.selectedLang);

    setState(() {
      translatedType = type;
      translatedName = name;
      translatedCity = city;
      _isTranslating = false;
    });
  }

  Future<String> _translateText(String text, String lang) async {
    try {
      final response = await http.post(
        Uri.parse("http://122.166.241.93:5100/translate"),
        headers: {"Content-Type": "application/json", "Accept": "application/json"},
        body: jsonEncode({"text": text, "targetLang": lang}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["pipelineResponse"]?[0]?["output"]?[0]?["target"] ?? text;
      } else {
        return text;
      }
    } catch (e) {
      return text;
    }
  }

  Future<void> _speakParkingDetails() async {
    if (_isSpeaking) {
      await _ttsPlayer?.stop();
      setState(() => _isSpeaking = false);
      return;
    }

    final type = translatedType ?? widget.parkingSpace.type;
    final name = translatedName ?? widget.parkingSpace.name;
    final city = translatedCity ?? widget.parkingSpace.city;
    final available = widget.parkingSpace.available;
    final distance = widget.parkingSpace.distanceKm.toStringAsFixed(2);

    final textToSpeak =
        "Parking type: $type. Name: $name. City: $city. Available slots: $available. Distance: $distance kilometers.";

    try {
      final response = await http.post(
        Uri.parse("http://122.166.241.93:5100/text_to_speech"),
        headers: {"Content-Type": "application/json", "Accept": "application/json"},
        body: jsonEncode({"text": textToSpeak, "Lang": widget.selectedLang}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final audioBase64 = data["pipelineResponse"]?[0]?["audio"]?[0]?["audioContent"];

        if (audioBase64 != null) {
          final audioBytes = base64Decode(audioBase64);
          final tempDir = await getTemporaryDirectory();
          final filePath = '${tempDir.path}/tts_parking.wav';
          final file = File(filePath);
          await file.writeAsBytes(audioBytes);

          _ttsPlayer ??= AudioPlayer();
          _ttsPlayer!.onPlayerComplete.listen((event) {
            setState(() => _isSpeaking = false);
          });

          setState(() => _isSpeaking = true);
          await _ttsPlayer!.play(DeviceFileSource(filePath));
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("TTS failed: ${response.statusCode}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("TTS error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(translatedName ?? widget.parkingSpace.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isTranslating
            ? const Center(child: CircularProgressIndicator())
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              translatedType ?? widget.parkingSpace.type,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(translatedCity ?? widget.parkingSpace.city),
            const SizedBox(height: 8),
            Text('${widget.parkingSpace.available} slots'),
            const SizedBox(height: 8),
            Text('${widget.parkingSpace.distanceKm.toStringAsFixed(2)} km'),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: _isTranslating ? null : _speakParkingDetails,
        backgroundColor: _isSpeaking ? Colors.red : Colors.blue,
        child: Icon(_isSpeaking ? Icons.stop : Icons.volume_up, size: 36),
      ),
    );
  }
}



class VoiceDemoPage extends StatefulWidget {
  const VoiceDemoPage({super.key});

  @override
  State<VoiceDemoPage> createState() => _VoiceDemoPageState();
}

class _VoiceDemoPageState extends State<VoiceDemoPage> {
  final AudioRecorder _recorder = AudioRecorder();
  bool _isTtsPlaying = false;

  bool _isRecording = false;
  String? _recordedFilePath;
  String _recognizedText = '';
  AudioPlayer? _ttsPlayer;
  bool _isProcessing = false;
  bool _isFabPressed = false;
  Timer? _recordingTimer;
  int _recordingDuration = 0;
  String _selectedLang = "en";

  late final Map<String, dynamic> _originalParkingData; // keep original (immutable)
  late Map<String, dynamic> parkingData;

  @override
  void initState() {
    super.initState();
    _initializeRecorder();


    _originalParkingData = {
      "city": "Thiruvananthapuram",
      "parkings": [
        {
          "type": "Metro Parking",
          "name": "Marine drive",
          "city": "Kochi",
          "available": 0,
          "distance_km": 165.6
        },
        {
          "type": "Metro Parking",
          "name": "Vadakkekotta - LHS OPEN LAND",
          "city": "Kochi",
          "available": 1,
          "distance_km": 166.33
        },
        {
          "type": "Metro Parking",
          "name": "Petta - LHS OPEN LAND",
          "city": "Kochi",
          "available": 0,
          "distance_km": 166.69
        },
        {
          "type": "Metro Parking",
          "name": "Thykkoodam",
          "city": "Kochi",
          "available": 6,
          "distance_km": 167.69
        }
      ]
    };

    // Initially show original
    parkingData = Map.from(_originalParkingData);

  }

  Future<void> _initializeRecorder() async {
    // Request microphone permission
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      _showSnackBar('Microphone permission is required');
      return;
    }

    // Check if the recorder has the required permissions
    if (await _recorder.hasPermission()) {
      print('Recorder initialized successfully');
    } else {
      _showSnackBar('Failed to get recording permissions');
    }
  }

  @override
  void dispose() {
    _recorder.dispose();
    _recordingTimer?.cancel();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    try {
      if (_isRecording) {
        // Stop recording
        _recordingTimer?.cancel();
        final path = await _recorder.stop();

        if (path != null) {
          print('Recording stopped. File saved at: $path');
          _recordedFilePath = path;

          // Check file size
          final file = File(path);
          final fileSize = await file.length();
          print('File size: $fileSize bytes');

          if (fileSize > 0) {
            setState(() {
              _isProcessing = true;
            });
            await _processRecordedAudio(path);
          } else {
            _showSnackBar('Recording failed - empty file');
          }
        }
      } else {
        // Start recording
        final Directory appDocDir = await getApplicationDocumentsDirectory();
        final String fileName =
            'audio_${DateTime.now().millisecondsSinceEpoch}.wav';
        final String filePath = '${appDocDir.path}/$fileName';

        print('Starting recording to: $filePath');

        // Configure recording settings
        const config = RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 16000,
          bitRate: 128000,
          numChannels: 1,
        );

        // Start recording
        await _recorder.start(config, path: filePath);

        // Start timer to track duration
        _recordingDuration = 0;
        _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
          setState(() {
            _recordingDuration++;
          });
        });

        print('Recording started');
      }

      setState(() {
        _isRecording = !_isRecording;
        if (!_isRecording) {
          _recordingDuration = 0;
        }
      });
    } catch (e) {
      print('Recording error: $e');
      _showSnackBar('Recording failed: $e');
      setState(() {
        _isRecording = false;
        _isProcessing = false;
        _recordingDuration = 0;
      });
      _recordingTimer?.cancel();
    }
  }

  Future<void> _textToSpeech(String text, String lang) async {
    try {
      final response = await http.post(
        Uri.parse("http://122.166.241.93:5100/text_to_speech"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "text": text,
          "Lang": lang,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Navigate response JSON safely
        final audioBase64 = data["pipelineResponse"]?[0]?["audio"]?[0]?["audioContent"];

        if (audioBase64 != null) {
          final audioBytes = base64Decode(audioBase64);

          // Save to temp file
          final tempDir = await getTemporaryDirectory();
          final filePath = '${tempDir.path}/tts_output.wav';
          final file = File(filePath);
          await file.writeAsBytes(audioBytes);

          // Play audio
          final player = AudioPlayer();
          await player.play(DeviceFileSource(filePath));
          print("Playing TTS audio...");
        } else {
          _showSnackBar("TTS response did not contain audio.");
        }
      } else {
        throw Exception("TTS API failed: ${response.statusCode}");
      }
    } catch (e) {
      print("TTS error: $e");
      _showSnackBar("Text-to-Speech failed: $e");
    }
  }

  Future<void> _processRecordedAudio(String filePath) async {
    try {
      final File audioFile = File(filePath);

      if (!await audioFile.exists()) {
        _showSnackBar('Audio file not found');
        setState(() => _isProcessing = false);
        return;
      }

      final fileSize = await audioFile.length();
      print("File path: $filePath");
      print("File size: $fileSize bytes");
      print("${parkingData["parkings"].toString()}");

      if (fileSize == 0) {
        _showSnackBar('Audio file is empty');
        setState(() => _isProcessing = false);
        return;
      }

      final bytes = await audioFile.readAsBytes();
      final base64Audio = base64Encode(bytes);

      print('Base64 WAV audio length: ${base64Audio.length}');
      print('the base audio is ${base64Audio}');
      print('Original file size: ${bytes.length} bytes');

      // Send to backend
      final response = await http.post(
        Uri.parse("http://122.166.241.93:5100/speech_to_text"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "base64": base64Audio,
          "targetLang": "en",
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("Response: ${response.body}");
        final recognizedText = data["pipelineResponse"]?[0]?["output"]?[0]
        ?["source"] ??
            "No text recognized";

        setState(() {
          _recognizedText = recognizedText;
          _isProcessing = false;
        });
        print("navigated");

        _navigateBasedOnText(recognizedText);
      } else {
        throw Exception(
            'Server error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Processing error: $e');
      setState(() {
        _isProcessing = false;
      });
      _showSnackBar('Failed to process audio: $e');
    }
  }

  //THIS TAKES ENTIRE ARRAY

  Future<Map<String, dynamic>> translateJson(
      Map<String, dynamic> jsonData, String targetLang) async {
    Map<String, dynamic> translatedJson = {};

    for (var entry in jsonData.entries) {
      final key = entry.key;
      final value = entry.value;

      if (value is String) {
        // Translate string
        translatedJson[key] = await _translateText(value, targetLang);
      } else if (value is Map<String, dynamic>) {
        // Recursive call for nested Map
        translatedJson[key] = await translateJson(value, targetLang);
      } else if (value is List) {
        // Translate each element in the list
        List translatedList = [];
        for (var item in value) {
          if (item is String) {
            translatedList.add(await _translateText(item, targetLang));
          } else if (item is Map<String, dynamic>) {
            translatedList.add(await translateJson(item, targetLang));
          } else {
            translatedList.add(item); // Leave as-is for other types
          }
        }
        translatedJson[key] = translatedList;
      } else {
        translatedJson[key] = value; // Leave as-is for numbers, bool, null
      }
    }

    return translatedJson;
  }

  //THIS TAKE ONLY THE FIRST ELEMENT
  //
  // Future<Map<String, dynamic>> translateJson(
  //     Map<String, dynamic> jsonData, String targetLang) async {
  //   Map<String, dynamic> translatedJson = {};
  //
  //   for (var entry in jsonData.entries) {
  //     final key = entry.key;
  //     final value = entry.value;
  //
  //     if (value is String) {
  //       // Translate string
  //       translatedJson[key] = await _translateText(value, targetLang);
  //     } else if (value is Map<String, dynamic>) {
  //       // Recursive call for nested Map
  //       translatedJson[key] = await translateJson(value, targetLang);
  //     } else if (value is List) {
  //       // Only translate the first element if it is a Map or String
  //       List translatedList = [];
  //       if (value.isNotEmpty) {
  //         var first = value.first;
  //         if (first is String) {
  //           translatedList.add(await _translateText(first, targetLang));
  //         } else if (first is Map<String, dynamic>) {
  //           translatedList.add(await translateJson(first, targetLang));
  //         } else {
  //           translatedList.add(first);
  //         }
  //
  //         // Keep the rest of the list as-is
  //         translatedList.addAll(value.sublist(1));
  //       }
  //       translatedJson[key] = translatedList;
  //     } else {
  //       translatedJson[key] = value; // Leave as-is for numbers, bool, null
  //     }
  //   }
  //
  //   return translatedJson;
  // }

  void _translateParkingData(String lang) async {
    setState(() {
      _isProcessing = true;
      _selectedLang = lang;
    });

    final translatedData = await translateJson(_originalParkingData, lang);

    // setState(() {
    //   parkingData.clear();
    //   parkingData.addAll(translatedData);
    //   _isProcessing = false;
    // });

    setState(() {
      parkingData = translatedData; // Replace UI copy only
      _isProcessing = false;
    });

    _showSnackBar("Translation complete!");
  }

// Helper function for translating a single string
  Future<String> _translateText(String text, String targetLang) async {
    try {
      final response = await http.post(
        Uri.parse("http://122.166.241.93:5100/translate"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({"text": text, "targetLang": targetLang}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final translated =
            data["pipelineResponse"]?[0]?["output"]?[0]?["target"] ?? text;
        return translated;
      } else {
        print("Translation API failed: ${response.statusCode}");
        return text;
      }
    } catch (e) {
      print("Translation error: $e");
      return text;
    }
  }


//TODO :Find whats differnt between these two functions
//   void _navigateBasedOnText(String text) {
//     final lowerText = text.toLowerCase();
//     print("lowertext is $lowerText");
//
//     final List<dynamic> parkings = parkingData["parkings"];
//     print("parkings $parkings");
//
//     Map<String, dynamic>? match;
//     try {
//       match = parkings.firstWhere(
//         (parking) {
//           final name = parking["name"].toString().toLowerCase();
//           final city = parking["city"].toString().toLowerCase();
//           return name.contains(lowerText) || city.contains(lowerText);
//         },
//       ) as Map<String, dynamic>?;
//     } catch (e) {
//       match = null;
//     }
//
//     if (match != null && match.isNotEmpty) {
//       final parkingSpace = ParkingSpace(
//         type: match["type"],
//         name: match["name"],
//         city: match["city"],
//         available: match["available"],
//         distanceKm: match["distance_km"].toDouble(),
//       );
//
//       print("match found: ${parkingSpace.name}");
//
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => ParkingspaceDetails(parkingSpace: parkingSpace),
//         ),
//       );
//     } else {
//       print("match not found");
//       _showSnackBar("No matching parking found for: $text");
//     }
//   }


  void _navigateBasedOnText(String text) {
    final lowerText = text.toLowerCase();
    print("lowertext is $lowerText");

    final List<dynamic> parkings = _originalParkingData["parkings"];
    print("parkings $parkings");

    Map<String, dynamic>? bestMatch;
    double bestScore = 0.0;

    for (var parking in parkings) {
      final name = parking["name"].toString().toLowerCase();

      // Compare user text with parking name
      double score = StringSimilarity.compareTwoStrings(lowerText, name);

      if (score > bestScore) {
        bestScore = score;
        bestMatch = parking as Map<String, dynamic>;
      }
    }

    // Only accept if similarity is above threshold
    if (bestMatch != null && bestScore > 0.05) {
      // final parkingSpace = ParkingSpace(
      //   type: bestMatch["type"],
      //   name: bestMatch["name"],
      //   city: bestMatch["city"],
      //   available: bestMatch["available"],
      //   distanceKm: bestMatch["distance_km"].toDouble(),
      // );

      // print("Best match: ${parkingSpace.name}, score=$bestScore");

      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => ParkingspaceDetails(
      //       parkingSpace: parkingSpace,
      //       selectedLang: _selectedLang,),
      //   ),
      // );
    } else {
      print("No close match found");
      _showSnackBar("No matching parking found for: $text");
    }
  }


  // void _navigateBasedOnText(String text) {
  //   final lowerText = text.toLowerCase();
  //   print("lowertext is $lowerText");
  //
  //   final List<dynamic> parkings = parkingData["parkings"];
  //   print("parkings ${parkings}");
  //   final match = parkings.firstWhere(
  //         (parking) {
  //       final name = parking["name"].toString().toLowerCase();
  //       final city = parking["city"].toString().toLowerCase();
  //       return name.contains(lowerText) || city.contains(lowerText);
  //     },
  //     orElse: () => <String, dynamic>{},
  //   );
  //
  //
  //   if (match != null) {
  //     final parkingSpace = ParkingSpace(
  //       type: match["type"],
  //       name: match["name"],
  //       city: match["city"],
  //       available: match["available"],
  //       distanceKm: match["distance_km"].toDouble(),
  //     );
  //
  //     print("match found: ${parkingSpace.name}");
  //
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => ParkingspaceDetails(parkingSpace: parkingSpace),
  //       ),
  //     );
  //   } else {
  //     print("match not found");
  //     _showSnackBar("No matching parking found for: $text");
  //   }
  // }

  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Voice Demo - WAV Recording"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Stack(children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              Expanded(
                child: ListView.builder(
                  itemCount: parkingData["parkings"].length,
                  itemBuilder: (context, index) {
                    final parking = parkingData["parkings"][index];
                    return InkWell(
                      onTap: () {
                        final parking = parkingData["parkings"][index];
                        // final parkingSpace = ParkingSpace(
                        //   type: parking["type"],
                        //   name: parking["name"],
                        //   city: parking["city"],
                        //   available: parking["available"],
                        //   distanceKm: parking["distance_km"].toDouble(),
                        // );

                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) =>
                        //         ParkingspaceDetails(
                        //           parkingSpace: parkingSpace,
                        //           selectedLang: _selectedLang,),
                        //   ),
                        // );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header Row
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      parking["type"],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Available: ${parking["available"]}",
                                    style: TextStyle(
                                      color: parking["available"] > 0
                                          ? Colors.green
                                          : Colors.red,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // Name
                              Text(
                                parking["name"],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),

                              // City
                              Text(
                                parking["city"],
                                style: const TextStyle(color: Colors.grey),
                              ),

                              const SizedBox(height: 10),

                              // Distance Row
                              Row(
                                children: [
                                  const Icon(Icons.directions_car,
                                      color: Colors.green),
                                  const SizedBox(width: 6),
                                  Text("${parking["distance_km"]} km"),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                    ;
                  },
                ),
              ),
              // File info display (for debugging)
              // if (_recordedFilePath != null && !_isProcessing) ...[
              //   const SizedBox(height: 20),
              //   Container(
              //     width: double.infinity,
              //     padding: const EdgeInsets.all(12),
              //     decoration: BoxDecoration(
              //       color: Colors.grey.shade100,
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         const Text(
              //           'Last Recording:',
              //           style: TextStyle(
              //             fontWeight: FontWeight.bold,
              //             fontSize: 14,
              //           ),
              //         ),
              //         const SizedBox(height: 4),
              //         Text(
              //           _recordedFilePath!.split('/').last,
              //           style: TextStyle(
              //             fontSize: 12,
              //             color: Colors.grey.shade600,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ],

              // Recognized text display
              // if (_recognizedText.isNotEmpty && !_isProcessing) ...[
              //   const SizedBox(height: 20),
              //   Container(
              //     width: double.infinity,
              //     padding: const EdgeInsets.all(16),
              //     decoration: BoxDecoration(
              //       color: Theme.of(context).colorScheme.primaryContainer,
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text(
              //           'Recognized Text:',
              //           style: TextStyle(
              //             fontWeight: FontWeight.bold,
              //             color: Theme.of(context).colorScheme.onPrimaryContainer,
              //           ),
              //         ),
              //         const SizedBox(height: 8),
              //         Text(
              //           _recognizedText,
              //           style: TextStyle(
              //             fontSize: 16,
              //             color: Theme.of(context).colorScheme.onPrimaryContainer,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ],

              // const Spacer(),

              // Recording instructions
              // if (!_isRecording && !_isProcessing) ...[
              //   Container(
              //     padding: const EdgeInsets.all(20),
              //     decoration: BoxDecoration(
              //       color: Theme.of(context).colorScheme.surfaceVariant,
              //       borderRadius: BorderRadius.circular(12),
              //     ),
              //     child: Column(
              //       children: [
              //         Icon(
              //           Icons.mic,
              //           size: 48,
              //           color: Theme.of(context).colorScheme.primary,
              //         ),
              //         const SizedBox(height: 12),
              //         Text(
              //           'Tap the microphone to start recording',
              //           textAlign: TextAlign.center,
              //           style: TextStyle(
              //             fontSize: 16,
              //             color: Theme.of(context).colorScheme.onSurfaceVariant,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ],

              // Container(
              //   child: PillActionBar(),
              // )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Visibility(
            // visible: _isFabPressed,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Translate Button
                        _buildItem(
                          context: context,
                          icon: Icons.translate,
                          label: 'Translate',
                          onTap: () async {
                            // Show language selection dialog
                            final selectedLang = await showDialog<String>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text("Select Language"),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ListTile(
                                      title: const Text("English"),
                                      onTap: () => Navigator.pop(context, "en"),
                                    ),
                                    ListTile(
                                      title: const Text("Malayalam"),
                                      onTap: () => Navigator.pop(context, "ml"),
                                    ),
                                    ListTile(
                                      title: const Text("Hindi"),
                                      onTap: () => Navigator.pop(context, "hi"),
                                    ),
                                    ListTile(
                                      title: const Text("Tamil"),
                                      onTap: () => Navigator.pop(context, "ta"),
                                    ),
                                    ListTile(
                                      title: const Text("Telugu"),
                                      onTap: () => Navigator.pop(context, "te"),
                                    ),
                                    // Add more languages here
                                  ],
                                ),
                              ),
                            );

                            if (selectedLang != null) {
                              _translateParkingData(selectedLang);
                            }
                          },
                        ),



                        Container(width: 1, height: 36, color: Colors.grey.withOpacity(0.25)),

                        // Record Button (only this one shows spinner / red state)
                        _buildItem(
                          context: context,
                          icon: _isRecording ? Icons.stop : Icons.fiber_manual_record,
                          label: _isRecording ? 'Stop' : 'Voice',
                          color: _isRecording ? Colors.red : null, // 🔴 red while recording
                          customWidget: _isProcessing
                              ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                              : null,
                          onTap: _isProcessing ? null : _toggleRecording,
                        ),

                        Container(width: 1, height: 36, color: Colors.grey.withOpacity(0.25)),

                        // Speech to Text Button
                        _buildItem(
                          context: context,
                          icon: _isTtsPlaying ? Icons.stop : Icons.volume_up,
                          label: _isTtsPlaying ? 'Stop TTS' : 'Text to speech',
                          color: _isTtsPlaying ? Colors.red : null,
                          customWidget: _isProcessing && !_isRecording
                              ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                              : null,
                          onTap: _isProcessing ? null : () async {
                            if (_isTtsPlaying) {
                              // Stop TTS
                              await _ttsPlayer?.stop();
                              setState(() {
                                _isTtsPlaying = false;
                              });
                            } else {
                              final parking = parkingData["parkings"][0];
                              final textToRead =
                                  "Parking available at ${parking["name"]} in ${parking["city"]}";

                              setState(() {
                                _isProcessing = true;
                              });

                              try {
                                _ttsPlayer = AudioPlayer();
                                _ttsPlayer!.onPlayerComplete.listen((event) {
                                  setState(() {
                                    _isTtsPlaying = false;
                                  });
                                });

                                // await _textToSpeech(textToRead, "en");
                                await _textToSpeech(textToRead, _selectedLang);

                                setState(() {
                                  _isTtsPlaying = true;
                                });
                              } catch (e) {
                                _showSnackBar("TTS failed: $e");
                              } finally {
                                setState(() {
                                  _isProcessing = false;
                                });
                              }
                            }
                          },
                        )

                      ],
                    )


                ),
              )
          ),
        ),
      ]),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _isProcessing ? null : _toggleRecording,
      //   backgroundColor:
      //       _isRecording ? Colors.red : Theme.of(context).colorScheme.primary,
      //   child: _isProcessing
      //       ? const SizedBox(
      //           width: 24,
      //           height: 24,
      //           child: CircularProgressIndicator(
      //             color: Colors.white,
      //             strokeWidth: 2,
      //           ),
      //         )
      //       : Icon(
      //           _isRecording ? Icons.stop : Icons.mic,
      //           size: 32,
      //           color: Colors.white,
      //         ),
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // floatingActionButton: const HorizontalExpandableFAB(),

      // floatingActionButton: FloatingActionButton(
      //   onPressed: (){
      //     setState(() {
      //       _isFabPressed = true;
      //     });
      //   },
      // backgroundColor:
      // _isRecording ? Colors.red : Theme.of(context).colorScheme.primary,
      // child: _isProcessing
      //     ? const SizedBox(
      //   width: 24,
      //   height: 24,
      //   child: CircularProgressIndicator(
      //     color: Colors.white,
      //     strokeWidth: 2,
      //   ),
      // )
      //     : Icon(
      //   _isRecording ? Icons.stop : Icons.mic,
      //   size: 32,
      //   color: Colors.white,
      // ),
      // ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildItem({
    required BuildContext context,
    IconData? icon,
    Widget? customWidget,
    required String label,
    required VoidCallback? onTap,
    Color? color,
  }) {
    final textStyle = Theme.of(context).textTheme.bodySmall;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: color ?? Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: customWidget ??
                      Icon(icon, size: 18, color: color != null ? Colors.white : null),
                ),
              ),
              const SizedBox(height: 6),
              Text(label, style: textStyle, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

}

class HorizontalExpandableFAB extends StatefulWidget {
  const HorizontalExpandableFAB({super.key});

  @override
  State<HorizontalExpandableFAB> createState() => _HorizontalExpandableFABState();
}

class _HorizontalExpandableFABState extends State<HorizontalExpandableFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (_isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() => _isExpanded = !_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // Background overlay for expanded buttons
          Positioned(
            right: 0,
            child: Row(
              children: [
                ScaleTransition(
                  scale: _animation,
                  child: FloatingActionButton(
                    heroTag: 'option1',
                    mini: true,
                    onPressed: () => print("Option 1 tapped"),
                    child: const Icon(Icons.add),
                  ),
                ),
                const SizedBox(width: 8),
                ScaleTransition(
                  scale: _animation,
                  child: FloatingActionButton(
                    heroTag: 'option2',
                    mini: true,
                    onPressed: () => print("Option 2 tapped"),
                    child: const Icon(Icons.camera_alt),
                  ),
                ),
                const SizedBox(width: 8),
                ScaleTransition(
                  scale: _animation,
                  child: FloatingActionButton(
                    heroTag: 'option3',
                    mini: true,
                    onPressed: () => print("Option 3 tapped"),
                    child: const Icon(Icons.map),
                  ),
                ),
              ],
            ),
          ),

          // Main FAB
          FloatingActionButton(
            onPressed: _toggle,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) =>
                  RotationTransition(turns: animation, child: child),
              child: Icon(
                _isExpanded ? Icons.close : Icons.menu,
                key: ValueKey<bool>(_isExpanded),
              ),
            ),
          ),
        ],
      ),
    );
  }
}




class PillActionBar extends StatelessWidget {
  final VoidCallback? onTranslate;
  final VoidCallback? onRecord;
  final VoidCallback? onSpeechToText;

  const PillActionBar({
    Key? key,
    this.onTranslate,
    this.onRecord,
    this.onSpeechToText,
  }) : super(key: key);

  Widget _buildItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    final textStyle = Theme.of(context).textTheme.bodySmall;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 24),
              const SizedBox(height: 6),
              Text(label, style: textStyle, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      shadowColor: Colors.black26,
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildItem(
              context: context,
              icon: Icons.translate,
              label: 'Translate',
              onTap: onTranslate,
            ),
            // vertical divider
            Container(width: 1, height: 36, color: Colors.grey.withOpacity(0.25)),
            _buildItem(
              context: context,
              icon: Icons.fiber_manual_record, // record icon
              label: 'Record',
              onTap: onRecord,
            ),
            Container(width: 1, height: 36, color: Colors.grey.withOpacity(0.25)),
            _buildItem(
              context: context,
              icon: Icons.mic_none, // speech to text icon
              label: 'Speech to Text',
              onTap: onSpeechToText,
            ),
          ],
        ),
      ),
    );
  }
}

// Example usage in a Scaffold
class PillDemoPage extends StatelessWidget {
  const PillDemoPage({Key? key}) : super(key: key);

  void _onTranslate() => debugPrint('Translate tapped');
  void _onRecord() => debugPrint('Record tapped');
  void _onSpeechToText() => debugPrint('Speech to text tapped');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pill Action Bar Demo')),
      body: Center(child: Text('Content goes here')),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Align(
          alignment: Alignment.center,
          child: PillActionBar(
            onTranslate: _onTranslate,
            onRecord: _onRecord,
            onSpeechToText: _onSpeechToText,
          ),
        ),
      ),
    );
  }
}
