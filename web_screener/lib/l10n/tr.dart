/// The words the app shows, in the language the user picked.
///
/// The English text is the key: a text with no translation stays English, and so does everything on the server,
/// which never loads a language. Pure Dart, because models shared with the server worker use it.
library;

/// The language in use and its translations.
class Translator {
  static String language = 'en';
  static Map<String, String> _table = const {};

  static void use(String code, Map<String, String> table) {
    language = code;
    _table = table;
  }

  static bool has(String english) => _table.containsKey(english);
}

final RegExp _blank = RegExp(r'\{(\w+)\}');

/// Puts [args] into the `{name}` blanks of [text], in one pass, so a value that holds braces is left alone.
String fillBlanks(String text, Map<String, Object?> args) => args.isEmpty
    ? text
    : text.replaceAllMapped(_blank, (m) => args.containsKey(m[1]) ? '${args[m[1]]}' : m[0]!);

/// [english] in the user's language, with [args] put into its `{name}` blanks.
String tr(String english, [Map<String, Object?> args = const {}]) =>
    fillBlanks(Translator._table[english] ?? english, args);

/// For an English word with two meanings ("Close" the button, "Close" the candle's price): the translation is
/// looked up as "context:english", and English shows [english] as it is.
String trIn(String context, String english) => Translator._table['$context:$english'] ?? english;

/// Marks a text that is translated later, where it is shown, with [tr]. Returns it unchanged.
String trKey(String english) => english;

/// [one] for a count of one and [other] for the rest; `{n}` in either becomes [count]. French and Portuguese use
/// the singular for none as well.
String trn(int count, String one, String other, [Map<String, Object?> args = const {}]) {
  final language = Translator.language;
  final single = language == 'fr' || language == 'pt' ? count <= 1 : count == 1;
  return tr(single ? one : other, {'n': count, ...args});
}

/// Capitals the way the language writes them: in Turkish, i becomes İ.
String trUpper(String text) =>
    Translator.language == 'tr' ? text.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase() : text.toUpperCase();
