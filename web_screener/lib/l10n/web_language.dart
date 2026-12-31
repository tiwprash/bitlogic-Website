import 'dart:html' as html;

import 'package:flutter/widgets.dart';

import 'tr.dart';
import 'web_strings.dart';

/// The browser screener's language: `?lang=de` in the address, or the language menu. English otherwise.
/// Nobody is switched by location or browser settings.
class WebLanguage {
  static const Map<String, String> names = {
    'en': 'English',
    'es': 'Español',
    'pt': 'Português',
    'fr': 'Français',
    'de': 'Deutsch',
    'nl': 'Nederlands',
    'da': 'Dansk',
    'nb': 'Norsk',
    'tr': 'Türkçe',
    'zh': '简体中文',
  };

  /// The site's section ids on each language's home page: features, indicators, exchanges, guides.
  static const Map<String, List<String>> _sections = {
    'es': ['funciones', 'indicadores', 'exchanges', 'guias'],
    'pt': ['recursos', 'indicadores', 'corretoras', 'guias'],
    'fr': ['fonctions', 'indicateurs', 'plateformes', 'guides'],
    'de': ['funktionen', 'indikatoren', 'boersen', 'ratgeber'],
    'nl': ['functies', 'indicatoren', 'exchanges', 'gidsen'],
    'da': ['funktioner', 'indikatorer', 'boerser', 'guider'],
    'nb': ['funksjoner', 'indikatorer', 'borser', 'guider'],
    'tr': ['ozellikler', 'indikatorler', 'borsalar', 'rehberler'],
    'zh': ['gongneng', 'zhibiao', 'jiaoyisuo', 'zhinan'],
  };

  static final ValueNotifier<String> current = ValueNotifier<String>('en');

  static void init() {
    final asked = (Uri.base.queryParameters['lang'] ?? 'en').toLowerCase();
    use(asked == 'no' ? 'nb' : asked);
  }

  static void use(String code) {
    final known = names.containsKey(code) ? code : 'en';
    Translator.use(known, translationsFor(known));
    current.value = known;
    // After the frame: Flutter writes the app's locale into the page itself when it starts.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      html.document.documentElement?.lang = known == 'zh' ? 'zh-Hans' : known;
    });
  }

  /// Picked in the menu: also put it in the address, so a reload or a shared link keeps it.
  static void pick(String code) {
    use(code);
    final uri = Uri.base;
    final query = Map<String, String>.from(uri.queryParameters)..remove('lang');
    if (code != 'en') query['lang'] = code;
    html.window.history.replaceState(null, '', Uri(path: uri.path, queryParameters: query.isEmpty ? null : query).toString());
  }

  static String get _home => current.value == 'en' ? '/' : '/${current.value == 'nb' ? 'no' : current.value}/';

  /// Opens a page of the site in the whole tab, also when the screener is embedded in one.
  static void open(String url) => html.window.open(url, '_top');

  static void openHome() => open(_home);

  /// [section]: 0 features, 1 indicators, 2 exchanges, 3 strategies (or the guides, where there is no strategy list).
  static void openSection(int section) {
    if (current.value == 'en') {
      open(const ['/#features', '/#indicators', '/#exchanges', '/strategies/'][section]);
    } else {
      open('$_home#${_sections[current.value]![section]}');
    }
  }
}
