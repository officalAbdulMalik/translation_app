import 'package:flutter/material.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/styles.dart';

import '../../../l10n/app_localizations.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  @override
  Widget build(BuildContext context) {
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
          AppLocalizations.of(context)!.privacyPolicyTitle,
          style: titleMedium(context).copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textColorLight,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.privacyIntro,
                style: titleSmall(context).copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: textColorLight,
                ),
              ),
              SizedBox(height: 10),
              Text(
                AppLocalizations.of(context)!.section1Title,
                style: titleSmall(context).copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: textColorLight,
                ),
              ),
              SizedBox(height: 10),
              buildStyledText(AppLocalizations.of(context)!.section1aTitle),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1aText1),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1aText2),
              buildStyledText(AppLocalizations.of(context)!.section1aText3),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1aText4),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1aText5),
              SizedBox(height: 10),
              buildStyledText(AppLocalizations.of(context)!.section1bTitle),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1bText1),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1bText2),
              buildStyledText(AppLocalizations.of(context)!.section1bText3),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1bText4),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1bText5),
              buildStyledText(AppLocalizations.of(context)!.section1bText6),
              SizedBox(height: 10),
              buildStyledText(AppLocalizations.of(context)!.section1cTitle),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1cText1),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1cText2),
              buildStyledText(AppLocalizations.of(context)!.section1cText3),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1cText4),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1cText5),
              buildStyledText(AppLocalizations.of(context)!.section1cText6),
              SizedBox(height: 10),
              buildStyledText(AppLocalizations.of(context)!.section1dTitle),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1dText1),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1dText2),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1dText3),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1dText4),
              Row(
                children: [
                  CircleAvatar(backgroundColor: textColorLight, radius: 2),
                  buildStyledText(AppLocalizations.of(context)!.section1dText5),
                ],
              ),
              buildStyledText(AppLocalizations.of(context)!.section1dText5),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStyledText(String text) {
    return Text(
      text,
      style: titleSmall(context).copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textColorLight,
      ),
    );
  }
}
