import 'package:flutter/material.dart';
import 'package:norsk_tolk/utils/app_constns.dart';
import '../../utils/colors.dart';
import '../../utils/styles.dart';

class LanguageSelector extends StatelessWidget {
  final String sourceLanguage;
  final String targetLanguage;
  final VoidCallback? onSwap;
  final Function(String)? onSourceLanguageChanged;
  final Function(String)? onTargetLanguageChanged;

  const LanguageSelector({
    super.key,
    required this.sourceLanguage,
    required this.targetLanguage,
    this.onSwap,
    this.onSourceLanguageChanged,
    this.onTargetLanguageChanged,
  });

  Future<void> _navigateAndSelect(BuildContext context, String current, bool isSource) async {
    final selected = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => LanguageSelectionPage(
          selectedLng: current,
        ),
      ),
    );

    if (selected != null && selected.isNotEmpty) {
      if (isSource) {
        onSourceLanguageChanged?.call(selected);
      } else {
        onTargetLanguageChanged?.call(selected);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          // Source Language
          Expanded(
            child: GestureDetector(
              onTap: () => _navigateAndSelect(context, sourceLanguage, true),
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
              onTap: () => _navigateAndSelect(context, targetLanguage, false),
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

class LanguageSelectionPage extends StatefulWidget {
  final String? selectedLng;

  const LanguageSelectionPage({super.key, this.selectedLng});

  @override
  State<LanguageSelectionPage> createState() => _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends State<LanguageSelectionPage> {
  late final ValueNotifier<String> selectedLanguage;
  late final TextEditingController searchController;
  late final ValueNotifier<List<String>> filteredLanguages;

  @override
  void initState() {
    super.initState();
    selectedLanguage = ValueNotifier<String>(
      widget.selectedLng ?? AppConstns.languages.first,
    );
    searchController = TextEditingController();
    filteredLanguages = ValueNotifier<List<String>>(AppConstns.languages);
  }

  void _filterLanguages(String query) {
    final lowerQuery = query.toLowerCase();
    final filtered = AppConstns.languages.where((lang) => lang.toLowerCase().contains(lowerQuery)).toList();
    filteredLanguages.value = filtered;
  }

  @override
  void dispose() {
    searchController.dispose();
    selectedLanguage.dispose();
    filteredLanguages.dispose();
    super.dispose();
  }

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
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 19,
            color: textColorLight,
          ),
        ),
        title: Text(
          'Select Language',
          style: titleMedium(context).copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textColorLight,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: searchController,
              onChanged: _filterLanguages,
              decoration: InputDecoration(
                hintText: 'Search language...',
                prefixIcon: const Icon(Icons.search, color: Color(0xffCCCCCC)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xffCCCCCC)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xffCCCCCC)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xff3F3BFF)),
                ),
              ),
            ),
          ),
          Expanded(
            child: ValueListenableBuilder<List<String>>(
              valueListenable: filteredLanguages,
              builder: (context, filteredList, _) {
                return ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final languageName = filteredList[index];
                    return Column(
                      children: [
                        if (index == 0) const Divider(color: Color(0xffCCCCCC)),
                        ListTile(
                          title: Text(
                            languageName,
                            style: bodyLarge(context).copyWith(
                              color: textColorLight,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(context, languageName);
                            selectedLanguage.value = languageName;
                          },
                          trailing: ValueListenableBuilder(
                            valueListenable: selectedLanguage,
                            builder: (context, value, _) {
                              return value.toLowerCase() == languageName.toLowerCase()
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
                                  : const SizedBox();
                            },
                          ),
                        ),
                        const Divider(color: Color(0xffCCCCCC)),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
