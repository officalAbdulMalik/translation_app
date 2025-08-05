import 'package:flutter/material.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/images.dart';
import 'package:norsk_tolk/utils/styles.dart';
import 'package:norsk_tolk/views/settings/widgets/custom_text_tile.dart';

import '../../../l10n/app_localizations.dart';

class FaqsPage extends StatefulWidget {
  const FaqsPage({super.key});

  @override
  State<FaqsPage> createState() => _FaqsPageState();
}

class _FaqsPageState extends State<FaqsPage> {
  bool _showAnswer = false;

  void _toggleAnswer() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: 19,
              color: textColorLight,
            )),
        title: Text(
          AppLocalizations.of(context)!.supportFaqTitle,
          style: titleMedium(context).copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textColorLight,
          ),
        ),
      ),
      body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(children: [
            Container(
                height: size.height * 0.8,
                width: double.infinity,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(Images.mapImage))),
                child: SingleChildScrollView(
                  child: Column(children: [
                    Container(
                      height:
                          _showAnswer ? size.height * 0.3 : size.height * 0.18,
                      width: size.width * 0.865,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onPrimary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.faq1Question,
                                  style: titleSmall(context).copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: textColorLight,
                                  ),
                                ),
                                Spacer(),
                                GestureDetector(
                                  onTap: _toggleAnswer,
                                  child: Image.asset(
                                    Images.strokeImage,
                                    height: 50,
                                    width: 10,
                                  ),
                                )
                              ],
                            ),
                            if (_showAnswer)
                              Text(
                                AppLocalizations.of(context)!.faq1Answer,
                                style: titleSmall(context).copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: textColorLight,
                                ),
                              )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    CustomTextTile(
                      title: AppLocalizations.of(context)!.faqQ5,
                      trailingImageAsset: Images.strokeImage,
                      onTap: () {
                        // Navigate to help page or show dialog
                      },
                    ),
                    SizedBox(height: 30),
                    CustomTextTile(
                      title: AppLocalizations.of(context)!.faq2Question,
                      trailingImageAsset: Images.strokeImage,
                      onTap: () {
                        // Navigate to help page or show dialog
                      },
                    ),
                    SizedBox(height: 30),
                    CustomTextTile(
                      title: AppLocalizations.of(context)!.faq3Question,
                      trailingImageAsset: Images.strokeImage,
                      onTap: () {
                        // Navigate to help page or show dialog
                      },
                    ),
                    SizedBox(height: 30),
                    CustomTextTile(
                      title: AppLocalizations.of(context)!.faq4Question,
                      trailingImageAsset: Images.strokeImage,
                      onTap: () {},
                    ),
                    SizedBox(height: 50),
                    Column(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.faqContactPrompt,
                          style: titleSmall(context).copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: textColorLight,
                          ),
                        ),
                        Text(
                          AppLocalizations.of(context)!.faqSupportEmail,
                          style: titleSmall(context).copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: blueColorText,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 20),
                  ]),
                )),
          ])),
    );
  }
}
