import 'package:aniverse/database_helper/database_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef IsEnglish = bool;

class AnimeLanguageCubit extends Cubit<IsEnglish> {
  AnimeLanguageCubit() : super(false) {
    _fetchAnimeTitleLanguage();
  }

  bool get isEnglish => state;

  Future _fetchAnimeTitleLanguage() async {
    final isEnglish = await DatabaseHelper.instance.isEnglish;
    emit(isEnglish);
  }

  Future changeAnimeTitleLanguage({required bool isEnglish}) async {
    await DatabaseHelper.instance.setIsEnglish(isEnglish);
    emit(isEnglish);
  }
}
