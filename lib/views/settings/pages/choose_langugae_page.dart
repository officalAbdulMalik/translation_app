import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:norsk_tolk/l10n/app_localizations.dart';
import 'package:norsk_tolk/utils/app_constns.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/styles.dart';
import 'package:norsk_tolk/views/settings/controller/app_language_controller.dart';

class LanguageSelectionPage extends StatelessWidget {
  final List<Locale> locales = [
    Locale('en'),
    Locale('no'),
  ];

  LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the current locale from AppLanguageController
    final appLanguageController = Get.find<AppLanguageController>();
    final currentLocale = appLanguageController.locale;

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
          AppLocalizations.of(context)!.chooseLanguageTitle,
          style: titleMedium(context).copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textColorLight,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: AppConstns.languages.length,
        itemBuilder: (context, index) {
          final locale = AppConstns.locales[index];
          final languageName = AppConstns.languages[index];

          return Column(
            children: [
              if (index == 0)
                const SizedBox(
                  width: 428,
                  child: Divider(
                    color: Color(0xffCCCCCC),
                  ),
                ),
              ListTile(
                title: Text(languageName,
                    style:
                        bodyLarge(context).copyWith(color: textColorLight, fontSize: 14, fontWeight: FontWeight.w500)),
                onTap: () async {
                  try {
                    // Change the language using GetX
                    await appLanguageController.changeLanguage(locale);
                    // Update the locale in GetX
                    Get.updateLocale(locale);
                  } catch (e) {
                    // Handle error here, for example, showing a SnackBar
                    Get.snackbar('Error', 'Failed to change language: $e', snackPosition: SnackPosition.BOTTOM);
                  }
                },
                trailing: (locale.languageCode == currentLocale.languageCode)
                    ? Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xff3F3BFF),
                            width: 2,
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(2.0),
                          child: Icon(
                            Icons.check,
                            color: Color(0xff3F3BFF),
                            size: 16,
                          ),
                        ),
                      )
                    : null,
              ),
              const SizedBox(
                width: 392,
                child: Divider(
                  color: Color(0xffCCCCCC),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
