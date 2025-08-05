import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/images.dart';
import 'package:norsk_tolk/utils/styles.dart';
import 'package:norsk_tolk/views/settings/pages/choose_langugae_page.dart';
import 'package:norsk_tolk/views/settings/pages/faqs_page.dart';
import 'package:norsk_tolk/views/settings/pages/privacy_policy_page.dart';
import 'package:norsk_tolk/views/settings/pages/subscription_page.dart';
import 'package:norsk_tolk/views/settings/widgets/custom_navigation_tile.dart';

import '../../../l10n/app_localizations.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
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
          AppLocalizations.of(context)!.settingsTitle,
          style: titleMedium(context).copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textColorLight,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Image.asset(
                  Images.profileImage,
                  height: 70,
                  width: 70,
                ),
                title: Text(
                  'Aqib Javid',
                  style: titleMedium(context).copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: textColorLight,
                  ),
                ),
                subtitle: Text(
                  'aqib.javid990@gmail.com',
                  style: titleSmall(context).copyWith(
                    fontSize: 16,
                    color: hintTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Container(
                height: size.height * 0.7,
                width: double.infinity,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(Images.mapImage))),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Container(
                        height: size.height * 0.12,
                        width: size.width * 0.87,
                        decoration: BoxDecoration(
                            color: shadowColorBlue,
                            borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          children: [
                            SizedBox(width: 20),
                            CircleAvatar(
                              backgroundColor: textColorDark,
                              radius: 30,
                              child: Image.asset(
                                Images.crownImage,
                                height: 50,
                                width: 60,
                              ),
                            ),
                            SizedBox(width: 20),
                            Text(
                              AppLocalizations.of(context)!.becomePro,
                              style: titleMedium(context).copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: textColorLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      CustomNavigationTile(
                        icon: Images.arrowRightIcon,
                        textColor: textColorLight,
                        title: AppLocalizations.of(context)!.termsAndConditions,
                        iconAsset: Images.creditCard,
                        onTap: () {},
                      ),
                      SizedBox(height: 20),
                      CustomNavigationTile(
                        icon: Images.arrowRightIcon,
                        textColor: textColorLight,
                        title: AppLocalizations.of(context)!
                            .subscriptionManagement,
                        iconAsset: Images.creditCard,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => SubscriptionPage()),
                          );
                        },
                      ),
                      SizedBox(height: 20),
                      CustomNavigationTile(
                        icon: Images.arrowRightIcon,
                        textColor: textColorLight,
                        title: AppLocalizations.of(context)!.supportAndFaq,
                        iconAsset: Images.faqImage,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => FaqsPage()),
                          );
                        },
                      ),
                      SizedBox(height: 20),
                      CustomNavigationTile(
                        icon: Images.arrowRightIcon,
                        textColor: textColorLight,
                        title: AppLocalizations.of(context)!.privacyPolicy,
                        iconAsset: Images.fileImage,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => PrivacyPolicyPage()),
                          );
                        },
                      ),
                      SizedBox(height: 20),
                      CustomNavigationTile(
                        icon: Images.arrowRightIcon,
                        textColor: textColorLight,
                        title:
                            AppLocalizations.of(context)!.chooseLanguageTitle,
                        iconAsset: Images.languageImage,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => LanguageSelectionPage()),
                          );
                        },
                      ),
                      SizedBox(height: 20),
                      CustomNavigationTile(
                        icon: Images.arrowRightRedIcon,
                        textColor: redColorText,
                        title: AppLocalizations.of(context)!.logout,
                        iconAsset: Images.logoutImage,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
