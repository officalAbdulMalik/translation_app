import 'package:flutter/material.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/images.dart';
import 'package:norsk_tolk/utils/styles.dart';

import '../../../l10n/app_localizations.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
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
          AppLocalizations.of(context)!.yourPlanTitle,
          style: titleMedium(context).copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textColorLight,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Card(
              elevation: 5,
              shadowColor: const Color.fromARGB(255, 255, 252, 252),
              child: Container(
                height: size.height * 0.14,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .onPrimary, // Use theme colors
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(width: 10),
                      Text(
                        AppLocalizations.of(context)!.premiumPlanLabel,
                        style: titleMedium(context).copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: textColorLight,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.renewsLabel,
                            style: bodyLarge(context).copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: hintColorLight,
                            ),
                          ),
                          Text(
                            AppLocalizations.of(context)!.cancelLabel,
                            style: bodyLarge(context).copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: redColorText,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Container(
              height: size.height * 0.6,
              width: double.infinity,
              decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(Images.mapImage))),
              child: Column(
                children: [
                  SizedBox(height: 5),
                  Container(
                    height: size.height * 0.08,
                    width: size.width * 0.865,
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .onPrimary, // Use theme colors
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 10),
                        Image.asset(
                          Images.masterCard,
                          height: 50,
                          width: 60,
                        ),
                        Text(
                          '1234 **** **** **82',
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        const SizedBox(width: 10),
                        IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.add,
                              color: textColorLight,
                            )),
                        Text(
                          AppLocalizations.of(context)!.addNewCardLabel,
                          style: titleMedium(context).copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: textColorLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
