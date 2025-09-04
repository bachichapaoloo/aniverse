import 'package:aniverse/common/styles/paddings.dart';
import 'package:aniverse/cubits/anime_language_cubit.dart';
import 'package:aniverse/cubits/theme_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: Paddings.defaultPadding,
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ThemeSwitchWdiget(),
          SizedBox(height: 20),
          AnimeTitleLanguageSwitch(),
        ]),
      ),
    );
  }
}

class ThemeSwitchWdiget extends StatefulWidget {
  const ThemeSwitchWdiget({super.key});

  @override
  State<ThemeSwitchWdiget> createState() => _ThemeSwitchWdigetState();
}

class _ThemeSwitchWdigetState extends State<ThemeSwitchWdiget> {
  bool isDarkMode = false;

  Future<void> toggleDarkMode(value) async {
    setState(() => isDarkMode = !isDarkMode);
    context.read<ThemeCubit>().changeTheme(isDarkMode: isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      const Text(
        'Dark Mode',
        style: TextStyle(
          fontSize: 18,
        ),
      ),
      BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, state) {
          isDarkMode = state == ThemeMode.dark;
          return CupertinoSwitch(value: isDarkMode, onChanged: toggleDarkMode);
        },
      ),
    ]);
  }
}

class AnimeTitleLanguageSwitch extends StatefulWidget {
  const AnimeTitleLanguageSwitch({super.key});

  @override
  State<AnimeTitleLanguageSwitch> createState() => _AnimeTitleLanguageSwitchState();
}

class _AnimeTitleLanguageSwitchState extends State<AnimeTitleLanguageSwitch> {
  bool isEnglish = false;

  Future<void> toggleEnglish(_) async {
    setState(() => isEnglish = !isEnglish);
    context.read<AnimeLanguageCubit>().changeAnimeTitleLanguage(isEnglish: isEnglish);
  }

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      const Text(
        'Translate Title to English',
        style: TextStyle(
          fontSize: 18,
        ),
      ),
      BlocBuilder<AnimeLanguageCubit, bool>(
        builder: (context, state) {
          isEnglish = state;
          return CupertinoSwitch(value: isEnglish, onChanged: toggleEnglish);
        },
      ),
    ]);
  }
}
