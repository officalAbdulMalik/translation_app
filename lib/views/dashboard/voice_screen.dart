import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:norsk_tolk/common/toast.dart';
import 'package:norsk_tolk/models/language_data.dart';

import 'package:norsk_tolk/service/openai_service.dart';
import 'package:norsk_tolk/utils/app_constns.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/styles.dart';
import 'package:norsk_tolk/views/choose_language/choose_language.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceToVoiceWidget extends StatefulWidget {
  const VoiceToVoiceWidget({super.key});

  @override
  State<VoiceToVoiceWidget> createState() => _VoiceToVoiceWidgetState();
}

class _VoiceToVoiceWidgetState extends State<VoiceToVoiceWidget> {
  late stt.SpeechToText _speech;
  bool isListening = false;
  bool isFirstMicActive = false;

  String sourceLanuage = 'English';
  String targetLanguage = 'Urdu';

  String firstLangText = '';
  String secondLangText = '';
  final AudioPlayer player = AudioPlayer();
  bool isSpeaking = false;

  bool speakLoading1 = false;
  bool speakLoading2 = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _loadLanguages();
  }

  Future<void> _loadLanguages() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      sourceLanuage = prefs.getString('sourceLanguage') ?? 'Norwegian';
      targetLanguage = prefs.getString('targetLanguage') ?? 'English';
    });
  }

  Future<void> requestMicrophonePermission() async {
    var status = await Permission.microphone.request();
    if (status.isDenied || status.isPermanentlyDenied) {
      throw Exception('Microphone permission is required to use this feature.');
    }
  }

  void _openLanguageSelector(bool isSource) async {
    final allLanguages = [
      ...freeLanguages,
    ];

    String currentLng = isSource ? sourceLanuage : targetLanguage;

    final matchingLang = allLanguages.firstWhere(
      (lang) => lang.name == currentLng,
      orElse: () => Language(id: 1, name: 'English USA', code: 'en_US', isPremium: false),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChooseLanguage(
          selectedLanguageId: matchingLang.id,
          onLanguageSelected: (String selectedLanguage) async {
            final prefs = await SharedPreferences.getInstance();

            setState(() {
              if (isSource) {
                sourceLanuage = selectedLanguage;
                prefs.setString('sourceLanguage', sourceLanuage);
              } else {
                targetLanguage = selectedLanguage;
                prefs.setString('targetLanguage', targetLanguage);
              }
            });
          },
        ),
      ),
    );
  }

  Future<void> _startListening(bool isFirstMic) async {
    if (isListening) return; // Prevent parallel mic access

    await requestMicrophonePermission();
    bool available = await _speech.initialize();

    if (available) {
      setState(() {
        isListening = true;
        isFirstMicActive = isFirstMic;
      });

      _speech.listen(
        localeId: _getLocale(isFirstMic ? sourceLanuage : targetLanguage),
        onResult: (result) async {
          if (result.finalResult) {
            final spokenText = result.recognizedWords;
            // final translated = await _translateText(spokenText, isFirstMic);
            final translated = await OpenAIService().translate(
              isFirstMic ? firstLangText : targetLanguage,
              isFirstMic ? targetLanguage : sourceLanuage,
              spokenText,
            );

            setState(() {
              if (isFirstMic) {
                firstLangText = spokenText;
                secondLangText = translated;
              } else {
                secondLangText = spokenText;
                firstLangText = translated;
              }
              isListening = false;
              isFirstMicActive = false;
            });

            _speech.stop();
          }
        },
      );
    }
  }

  void _stopSpeak() async {
    await player.stop();
  }

  void _speakText(String text, String langCode, bool first) async {
    setState(() {
      if (first) {
        speakLoading1 = true;
      } else {
        speakLoading2 = true;
      }
    });
    Uint8List? voice = await OpenAIService().getSpeechFromOpenAI(text);
    if (voice == null || voice.isEmpty) {
      showToast('Failed to generate voice for $langCode');
      setState(() {
        if (first) {
          speakLoading1 = false;
        } else {
          speakLoading2 = false;
        }
      });
      return;
    }
    _toVoice(voice);
    setState(() {
      if (first) {
        speakLoading1 = false;
      } else {
        speakLoading2 = false;
      }
    });
  }

  _toVoice(Uint8List audioBytes) async {
    if (audioBytes.isEmpty) return;

    // Play the audio using AudioPlayer

    await player.play(BytesSource(audioBytes));
  }

  void _stopListening() {
    _speech.stop();
    _stopSpeak();
    setState(() {
      isListening = false;
      isFirstMicActive = false;
    });
  }

  String _getLocale(String language) {
    Map<String, String> languageLocales = AppConstns.languageLocales;
    return languageLocales[language] ?? 'en-US';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          40.verticalSpace,
          _buildTextCard(
            isFirstCard: true,
            label: sourceLanuage,
            text: firstLangText.isEmpty ? 'Speak in $sourceLanuage...' : firstLangText,
            onMicPressed: () => _startListening(true),
            isActive: isListening && isFirstMicActive,
          ),
          const SizedBox(height: 20),
          LanuageSelector(
            sourceLanguage: sourceLanuage,
            targetLanguage: targetLanguage,
            onTargetLanguageChanged: (p0) {
              _openLanguageSelector(false);
            },
            onSourceLanguageChanged: (f) {
              _openLanguageSelector(true);
            },
          ),
          const SizedBox(height: 20),
          _buildTextCard(
            isFirstCard: false,
            label: targetLanguage,
            text: secondLangText.isEmpty ? 'Speak in $targetLanguage...' : secondLangText,
            onMicPressed: () => _startListening(false),
            isActive: isListening && !isFirstMicActive,
          ),
        ],
      ),
    );
  }

  Widget _buildTextCard({
    required String label,
    required String text,
    required VoidCallback onMicPressed,
    required bool isActive,
    required bool isFirstCard,
  }) {
    return Transform.rotate(
      angle: isFirstCard ? 3.14 : 0, // Rotate the second card by 180 degrees
      child: Container(
        height: 250.sp,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: isActive ? [BoxShadow(color: Colors.blue.shade200, blurRadius: 12, offset: Offset(0, 4))] : [],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(child: SingleChildScrollView(child: Text(text))),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: isListening && isActive ? Colors.red : Colors.blue,
                  child: IconButton(
                    icon: Icon(
                      isListening && isActive ? Icons.stop : Icons.mic,
                      color: Colors.white,
                    ),
                    onPressed: isListening && isActive ? _stopListening : onMicPressed,
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                    child: (isFirstCard ? speakLoading1 : speakLoading2)
                        ? SizedBox(
                            height: 30,
                            width: 30,
                            child: CircularProgressIndicator(
                              color: Colors.blue,
                            ),
                          )
                        : CircleAvatar(
                            backgroundColor: Colors.blue,
                            child: GestureDetector(
                              onTap: () => _speakText(text, label, isFirstCard),
                              child: const Icon(Icons.volume_up, color: Colors.white, size: 24),
                            ),
                          )),
                Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      if (label == sourceLanuage) firstLangText = '';
                      if (label == targetLanguage) secondLangText = '';
                    });
                  },
                  child: const Text('Clear'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LanuageSelector extends StatelessWidget {
  const LanuageSelector(
      {super.key,
      required this.sourceLanguage,
      required this.targetLanguage,
      this.onSwap,
      this.onSourceLanguageChanged,
      this.onTargetLanguageChanged});

  final String sourceLanguage;
  final String targetLanguage;
  final VoidCallback? onSwap;
  final Function(String)? onSourceLanguageChanged;
  final Function(String)? onTargetLanguageChanged;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          // Source Language
          Expanded(
            child: GestureDetector(
              onTap: () => onSourceLanguageChanged?.call(sourceLanguage),
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: dividerColorLight),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                      color: textColorLight.withOpacity(.03),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    sourceLanguage,
                    style: labelSmall(context).copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: textColorLight,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Swap Button
          GestureDetector(
            onTap: onSwap,
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.swap_horiz,
                size: 20,
                color: textColorLight,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Target Language
          Expanded(
            child: GestureDetector(
              onTap: () => onTargetLanguageChanged?.call(targetLanguage),
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: dividerColorLight),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                      color: textColorLight.withOpacity(.03),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    targetLanguage,
                    style: labelSmall(context).copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: textColorLight,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class LanguagePicker extends StatelessWidget {
//   final String firstLanguage;
//   final String secondLanguage;
//   final Function(String, String) onChanged;

//   final List<String> languages = [
//     'English',
//     'Urdu',
//     'French',
//     'Hindi',
//     'Spanish',
//     'Arabic',
//   ];

//   LanguagePicker({
//     super.key,
//     required this.firstLanguage,
//     required this.secondLanguage,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(child: _buildDropdown(firstLanguage, (val) => onChanged(val, secondLanguage))),
//         const Padding(
//           padding: EdgeInsets.symmetric(horizontal: 8),
//           child: Icon(Icons.swap_horiz),
//         ),
//         Expanded(child: _buildDropdown(secondLanguage, (val) => onChanged(firstLanguage, val))),
//       ],
//     );
//   }

//   Widget _buildDropdown(String value, ValueChanged<String> onChangedLang) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: DropdownButtonHideUnderline(

//         child: DropdownButton<String>(
//           value: value,
//           isExpanded: true,
//           items: languages.map((lang) => DropdownMenuItem(value: lang, child: Text(lang))).toList(),
//           onChanged: (val) => onChangedLang(val!),
//         ),
//       ),
//     );
//   }
// }
