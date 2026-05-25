import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'zh_Hans', 'hi'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? zh_HansText = '',
    String? hiText = '',
  }) =>
      [enText, zh_HansText, hiText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // HomePage
  {
    'w3btnlu7': {
      'en': 'Search events according to name, category.',
      'hi': '',
      'zh_Hans': '',
    },
    'oe7r40fx': {
      'en': 'Location',
      'hi': '',
      'zh_Hans': '',
    },
    'x05vrf3s': {
      'en': 'Search...',
      'hi': '',
      'zh_Hans': '',
    },
    'puarnfnf': {
      'en': 'Mumbai',
      'hi': '',
      'zh_Hans': '',
    },
    '74crlzf8': {
      'en': 'Pune',
      'hi': '',
      'zh_Hans': '',
    },
    '98316151': {
      'en': 'Delhi',
      'hi': '',
      'zh_Hans': '',
    },
    'wnjddob3': {
      'en': 'Benguluru',
      'hi': '',
      'zh_Hans': '',
    },
    'vn720jgy': {
      'en': 'Trending',
      'hi': '',
      'zh_Hans': '',
    },
    'r65srseb': {
      'en': 'Explore all events',
      'hi': '',
      'zh_Hans': '',
    },
    '3sr37rvz': {
      'en': 'Categories',
      'hi': '',
      'zh_Hans': '',
    },
    '5kzomirf': {
      'en': 'Music',
      'hi': '',
      'zh_Hans': '',
    },
    't7yhb3at': {
      'en': 'Find your sound, feel the vibe',
      'hi': '',
      'zh_Hans': '',
    },
    'lywndgtp': {
      'en': 'Art',
      'hi': '',
      'zh_Hans': '',
    },
    '9rlzswla': {
      'en': 'Explore creativity without limits',
      'hi': '',
      'zh_Hans': '',
    },
    'smntvb36': {
      'en': 'Technology',
      'hi': '',
      'zh_Hans': '',
    },
    'tea33p39': {
      'en': 'Discover the power of what’s next',
      'hi': '',
      'zh_Hans': '',
    },
    'eg01s6jv': {
      'en': 'Food',
      'hi': '',
      'zh_Hans': '',
    },
    'koli55ak': {
      'en': 'Explore dishes that delight',
      'hi': '',
      'zh_Hans': '',
    },
    'i1mforov': {
      'en': 'Page Title',
      'hi': '',
      'zh_Hans': '',
    },
    '153ergna': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // Dashboard
  {
    'e24xdq92': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'u9nyxrwq': {
      'en': 'Search events according to name, category.',
      'hi': '',
      'zh_Hans': '',
    },
    'oo1knv8s': {
      'en': 'Location',
      'hi': '',
      'zh_Hans': '',
    },
    'adwo930x': {
      'en': 'Search...',
      'hi': '',
      'zh_Hans': '',
    },
    'liqnhfqr': {
      'en': 'Option 1',
      'hi': '',
      'zh_Hans': '',
    },
    'dferpg3s': {
      'en': 'Option 2',
      'hi': '',
      'zh_Hans': '',
    },
    'yjs8rc9e': {
      'en': 'Option 3',
      'hi': '',
      'zh_Hans': '',
    },
    '628crc8f': {
      'en': 'Trending',
      'hi': '',
      'zh_Hans': '',
    },
    'qwjn9erq': {
      'en': 'Explore all events',
      'hi': '',
      'zh_Hans': '',
    },
    'maj7zkau': {
      'en': 'Categories',
      'hi': '',
      'zh_Hans': '',
    },
    'iyxiridt': {
      'en': 'Music',
      'hi': '',
      'zh_Hans': '',
    },
    '466di75o': {
      'en': 'Find your sound, feel the vibe',
      'hi': '',
      'zh_Hans': '',
    },
    's6qclfpl': {
      'en': 'Art',
      'hi': '',
      'zh_Hans': '',
    },
    'fcbyikpg': {
      'en': 'Explore creativity without limits',
      'hi': '',
      'zh_Hans': '',
    },
    'outihuly': {
      'en': 'Technology',
      'hi': '',
      'zh_Hans': '',
    },
    'tm9lq18b': {
      'en': 'Discover the power of what’s next',
      'hi': '',
      'zh_Hans': '',
    },
    'mh1py0qy': {
      'en': 'Food',
      'hi': '',
      'zh_Hans': '',
    },
    'cjzpj36s': {
      'en': 'Explore dishes that delight',
      'hi': '',
      'zh_Hans': '',
    },
    'd2kzhaf3': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'oxllxv8i': {
      'en': 'OR',
      'hi': '',
      'zh_Hans': '',
    },
    'xajn0m3u': {
      'en': 'Event Image Path',
      'hi': '',
      'zh_Hans': '',
    },
    '06718ftz': {
      'en': 'Event Name',
      'hi': '',
      'zh_Hans': '',
    },
    'dqgs2pey': {
      'en': 'Event Description',
      'hi': '',
      'zh_Hans': '',
    },
    'utlo67uv': {
      'en': 'Select Event Category',
      'hi': '',
      'zh_Hans': '',
    },
    '48vhjxax': {
      'en': 'Search...',
      'hi': '',
      'zh_Hans': '',
    },
    'apqxzepz': {
      'en': 'Art Exhibition',
      'hi': '',
      'zh_Hans': '',
    },
    '72ark470': {
      'en': 'Music Concert',
      'hi': '',
      'zh_Hans': '',
    },
    'hvc0x0g8': {
      'en': 'Yoga Workshop',
      'hi': '',
      'zh_Hans': '',
    },
    'r6mifdv8': {
      'en': 'Tech Conference',
      'hi': '',
      'zh_Hans': '',
    },
    'imow626e': {
      'en': 'Price',
      'hi': '',
      'zh_Hans': '',
    },
    'zkdcbar7': {
      'en': 'Location',
      'hi': '',
      'zh_Hans': '',
    },
    'vkz9rari': {
      'en': 'Create Event',
      'hi': '',
      'zh_Hans': '',
    },
    '0igpbxjt': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'jtj4utv5': {
      'en': 'My Tickets',
      'hi': '',
      'zh_Hans': '',
    },
    '24w3mi4x': {
      'en': 'Jazz Night Live',
      'hi': '',
      'zh_Hans': '',
    },
    '19rjmnmo': {
      'en': 'Active',
      'hi': '',
      'zh_Hans': '',
    },
    '60605dd3': {
      'en': 'Ticket #JN2024-001',
      'hi': '',
      'zh_Hans': '',
    },
    'dntyxj3q': {
      'en': 'June 28, 2024 • 8:30 PM',
      'hi': '',
      'zh_Hans': '',
    },
    'yskpymw7': {
      'en': 'Section A, Row 5, Seat 12',
      'hi': '',
      'zh_Hans': '',
    },
    'vjp9u74u': {
      'en': '\$85.00',
      'hi': '',
      'zh_Hans': '',
    },
    '6g6d55j8': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'ytnkhqyv': {
      'en': 'Edit Profile',
      'hi': '',
      'zh_Hans': '',
    },
    'fn34n90c': {
      'en': 'Notifications',
      'hi': '',
      'zh_Hans': '',
    },
    'zsdybqeu': {
      'en': 'Settings',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // LoginPage
  {
    'jh3z49ho': {
      'en': 'Login',
      'hi': '',
      'zh_Hans': '',
    },
    '86avxfxa': {
      'en': 'Email',
      'hi': '',
      'zh_Hans': '',
    },
    'lqdmzfe5': {
      'en': 'Password',
      'hi': '',
      'zh_Hans': '',
    },
    'sw5pnnc5': {
      'en': 'Don\'t have an account? ',
      'hi': '',
      'zh_Hans': '',
    },
    'x8tch4j6': {
      'en': ' Sign Up',
      'hi': '',
      'zh_Hans': '',
    },
    'yecn03nx': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // SignUpPage
  {
    'fv033pgl': {
      'en': 'Create an account',
      'hi': '',
      'zh_Hans': '',
    },
    'dm0vriel': {
      'en': 'User Name',
      'hi': '',
      'zh_Hans': '',
    },
    'ajj38b7e': {
      'en': 'Email',
      'hi': '',
      'zh_Hans': '',
    },
    '69w8emjc': {
      'en': 'Password',
      'hi': '',
      'zh_Hans': '',
    },
    '4rrughr9': {
      'en': 'Confirm Password',
      'hi': '',
      'zh_Hans': '',
    },
    'jlexen2q': {
      'en': 'Already have an account? ',
      'hi': '',
      'zh_Hans': '',
    },
    'u95x6tbn': {
      'en': 'Sign In',
      'hi': '',
      'zh_Hans': '',
    },
    'w6f6aptd': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // AllEvents
  {
    'mbes1cq6': {
      'en': 'Upcoming Events',
      'hi': '',
      'zh_Hans': '',
    },
    '701vhw7u': {
      'en': 'Search according to title and category.',
      'hi': '',
      'zh_Hans': '',
    },
    '20jy3fps': {
      'en': 'Option 1',
      'hi': '',
      'zh_Hans': '',
    },
    'oo4bked5': {
      'en': 'All Events',
      'hi': '',
      'zh_Hans': '',
    },
    '7uru0xij': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // dummy
  {
    '4f9ygc4j': {
      'en': 'Option 1',
      'hi': '',
      'zh_Hans': '',
    },
    '1vw0gpsl': {
      'en': 'Option 2',
      'hi': '',
      'zh_Hans': '',
    },
    'hyudediv': {
      'en': 'Option 3',
      'hi': '',
      'zh_Hans': '',
    },
    'tmtoewsq': {
      'en': 'Option 4',
      'hi': '',
      'zh_Hans': '',
    },
    'n9xb4ta1': {
      'en': 'TextField',
      'hi': '',
      'zh_Hans': '',
    },
    '37ycmg9u': {
      'en': 'Button',
      'hi': '',
      'zh_Hans': '',
    },
    'hnd6znxc': {
      'en': 'Hello World',
      'hi': '',
      'zh_Hans': '',
    },
    'uqyzhc93': {
      'en': 'TextField',
      'hi': '',
      'zh_Hans': '',
    },
    'fbj39z4i': {
      'en': 'Page Title',
      'hi': '',
      'zh_Hans': '',
    },
    '5iuhis91': {
      'en': 'Hello User',
      'hi': '',
      'zh_Hans': '',
    },
    'dux5euhe': {
      'en': 'SQLite Database',
      'hi': '',
      'zh_Hans': '',
    },
    '54ap6l6i': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'tlxzxdq7': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // DashboardPage
  {
    'kfw6z0vp': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '431qlxm3': {
      'en': 'Search events according to name, category.',
      'hi': '',
      'zh_Hans': '',
    },
    'wmxyllh9': {
      'en': 'Location',
      'hi': '',
      'zh_Hans': '',
    },
    'lomxc6qf': {
      'en': 'Search...',
      'hi': '',
      'zh_Hans': '',
    },
    'q8g8d89l': {
      'en': 'Option 1',
      'hi': '',
      'zh_Hans': '',
    },
    'p7np1gkd': {
      'en': 'Option 2',
      'hi': '',
      'zh_Hans': '',
    },
    'f523y3vy': {
      'en': 'Option 3',
      'hi': '',
      'zh_Hans': '',
    },
    'u1pz5brz': {
      'en': 'Trending',
      'hi': '',
      'zh_Hans': '',
    },
    '17dxxfge': {
      'en': 'Explore all events',
      'hi': '',
      'zh_Hans': '',
    },
    '8zfmu85r': {
      'en': 'Categories',
      'hi': '',
      'zh_Hans': '',
    },
    'mfkyt9os': {
      'en': 'Music',
      'hi': '',
      'zh_Hans': '',
    },
    'rklv8ih7': {
      'en': 'Find your sound, feel the vibe',
      'hi': '',
      'zh_Hans': '',
    },
    'l5cbv12p': {
      'en': 'Art',
      'hi': '',
      'zh_Hans': '',
    },
    'maikcu1s': {
      'en': 'Explore creativity without limits',
      'hi': '',
      'zh_Hans': '',
    },
    'qmy4usfo': {
      'en': 'Technology',
      'hi': '',
      'zh_Hans': '',
    },
    '2yadgl1l': {
      'en': 'Discover the power of what’s next',
      'hi': '',
      'zh_Hans': '',
    },
    'kp88f6u2': {
      'en': 'Food',
      'hi': '',
      'zh_Hans': '',
    },
    '28n8awwb': {
      'en': 'Explore dishes that delight',
      'hi': '',
      'zh_Hans': '',
    },
    'ync0ndwh': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '39fagtnl': {
      'en': 'Event Name',
      'hi': '',
      'zh_Hans': '',
    },
    'pz3gk2te': {
      'en': 'Event Description',
      'hi': '',
      'zh_Hans': '',
    },
    'lk1x87mk': {
      'en': 'Event Date',
      'hi': '',
      'zh_Hans': '',
    },
    'otzc4i0j': {
      'en': 'Event Time',
      'hi': '',
      'zh_Hans': '',
    },
    'vawqfe2g': {
      'en': 'Event Time',
      'hi': '',
      'zh_Hans': '',
    },
    '7pelv0ti': {
      'en': 'Select Event Category',
      'hi': '',
      'zh_Hans': '',
    },
    'b5np59i1': {
      'en': 'Search...',
      'hi': '',
      'zh_Hans': '',
    },
    'fyiclfp4': {
      'en': 'Gaming',
      'hi': '',
      'zh_Hans': '',
    },
    'm0jsalkt': {
      'en': 'Comedy',
      'hi': '',
      'zh_Hans': '',
    },
    'qxs5gv1t': {
      'en': 'Photography',
      'hi': '',
      'zh_Hans': '',
    },
    '9n48ak66': {
      'en': 'Sports',
      'hi': '',
      'zh_Hans': '',
    },
    '375eyvwl': {
      'en': 'Business',
      'hi': '',
      'zh_Hans': '',
    },
    'cah3l08x': {
      'en': 'Health',
      'hi': '',
      'zh_Hans': '',
    },
    '2wrldbh2': {
      'en': 'Food',
      'hi': '',
      'zh_Hans': '',
    },
    'vgojilp8': {
      'en': 'Technology',
      'hi': '',
      'zh_Hans': '',
    },
    'h7vugefz': {
      'en': 'Art',
      'hi': '',
      'zh_Hans': '',
    },
    'q6va8q15': {
      'en': 'Music',
      'hi': '',
      'zh_Hans': '',
    },
    'qa1a68ut': {
      'en': 'Price',
      'hi': '',
      'zh_Hans': '',
    },
    'tvvzt0mw': {
      'en': 'Location',
      'hi': '',
      'zh_Hans': '',
    },
    'wt1kg89g': {
      'en': 'Create Event',
      'hi': '',
      'zh_Hans': '',
    },
    '9q7p2gwq': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '7csd2acr': {
      'en': 'My Tickets',
      'hi': '',
      'zh_Hans': '',
    },
    '5qwog4ah': {
      'en': 'Jazz Night Live',
      'hi': '',
      'zh_Hans': '',
    },
    'zbs9j2ne': {
      'en': 'Active',
      'hi': '',
      'zh_Hans': '',
    },
    '7vhy9nez': {
      'en': 'Ticket #JN2024-001',
      'hi': '',
      'zh_Hans': '',
    },
    'c2rzdr55': {
      'en': 'June 28, 2024 • 8:30 PM',
      'hi': '',
      'zh_Hans': '',
    },
    'ssm00gcl': {
      'en': 'Section A, Row 5, Seat 12',
      'hi': '',
      'zh_Hans': '',
    },
    'eaiz5fd6': {
      'en': '\$85.00',
      'hi': '',
      'zh_Hans': '',
    },
    '41n44xwo': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'sxlu1dj5': {
      'en': 'Edit Profile',
      'hi': '',
      'zh_Hans': '',
    },
    'pxnd9sh7': {
      'en': 'Notifications',
      'hi': '',
      'zh_Hans': '',
    },
    'w1lp6y7p': {
      'en': 'Settings',
      'hi': '',
      'zh_Hans': '',
    },
    'e351zfyn': {
      'en': 'Hello User',
      'hi': '',
      'zh_Hans': '',
    },
    '0oxt71fp': {
      'en': 'SQLite Database',
      'hi': '',
      'zh_Hans': '',
    },
    '30pm9iu9': {
      'en': 'Custom Code Implementation',
      'hi': '',
      'zh_Hans': '',
    },
    '21ngmrla': {
      'en': 'Library',
      'hi': '',
      'zh_Hans': '',
    },
    'ztj73d4n': {
      'en': 'Dashboard',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // AllEventsPage
  {
    'u7k2fwv8': {
      'en': 'Upcoming Events',
      'hi': '',
      'zh_Hans': '',
    },
    '9dn8c6ts': {
      'en': 'Search according to title and category.',
      'hi': '',
      'zh_Hans': '',
    },
    'v5h70gzj': {
      'en': 'Option 1',
      'hi': '',
      'zh_Hans': '',
    },
    'yc7w3ksi': {
      'en': 'All Events',
      'hi': '',
      'zh_Hans': '',
    },
    'd2cxu0kt': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // TestPage
  {
    'sn9cr1ko': {
      'en': 'Button',
      'hi': '',
      'zh_Hans': '',
    },
    'g9aciqvp': {
      'en': 'Page Title',
      'hi': '',
      'zh_Hans': '',
    },
    '1wu2k6hi': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // AllProjects
  {
    '70lfmj8a': {
      'en': 'All Projects',
      'hi': '',
      'zh_Hans': '',
    },
    'e592nard': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // ProjectDetails
  {
    '7vpsgymk': {
      'en': 'Project Name',
      'hi': '',
      'zh_Hans': '',
    },
    'f3glb1o8': {
      'en': 'Project Name',
      'hi': '',
      'zh_Hans': '',
    },
    'ogju23d2': {
      'en': 'Objectives',
      'hi': '',
      'zh_Hans': '',
    },
    'tue6vsyw': {
      'en': 'Objectives',
      'hi': '',
      'zh_Hans': '',
    },
    't3f6hw8u': {
      'en': 'Summary',
      'hi': '',
      'zh_Hans': '',
    },
    'p84jvbit': {
      'en': 'Summary',
      'hi': '',
      'zh_Hans': '',
    },
    '4c39kvcl': {
      'en': 'Start Date',
      'hi': '',
      'zh_Hans': '',
    },
    'ik1ol2pm': {
      'en': 'Start Date',
      'hi': '',
      'zh_Hans': '',
    },
    'uvv3w94r': {
      'en': 'End date',
      'hi': '',
      'zh_Hans': '',
    },
    'kq4b770r': {
      'en': 'End Date',
      'hi': '',
      'zh_Hans': '',
    },
    'syg4y8cz': {
      'en': 'Status',
      'hi': '',
      'zh_Hans': '',
    },
    '7uxave4c': {
      'en': 'Status',
      'hi': '',
      'zh_Hans': '',
    },
    '8fjncuay': {
      'en': 'Client Name',
      'hi': '',
      'zh_Hans': '',
    },
    'lm7d59z5': {
      'en': 'Client Name',
      'hi': '',
      'zh_Hans': '',
    },
    '1s73fpzr': {
      'en': 'Budget',
      'hi': '',
      'zh_Hans': '',
    },
    '18r4nk7h': {
      'en': 'Budget',
      'hi': '',
      'zh_Hans': '',
    },
    'zyavircz': {
      'en': 'Known Issues',
      'hi': '',
      'zh_Hans': '',
    },
    'd5f60p2j': {
      'en': 'Known Issues',
      'hi': '',
      'zh_Hans': '',
    },
    '2xs41h2q': {
      'en': 'Dependencies',
      'hi': '',
      'zh_Hans': '',
    },
    's5qeymr9': {
      'en': 'Dependencies',
      'hi': '',
      'zh_Hans': '',
    },
    'fhn781mj': {
      'en': 'Comments',
      'hi': '',
      'zh_Hans': '',
    },
    'v8ogq6lt': {
      'en': 'Comments',
      'hi': '',
      'zh_Hans': '',
    },
    'u6wbl5pi': {
      'en': 'Update Project',
      'hi': '',
      'zh_Hans': '',
    },
    '06p2u077': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // CreateProject
  {
    'y4pygncg': {
      'en': 'Project Name',
      'hi': '',
      'zh_Hans': '',
    },
    '7lz7ug0o': {
      'en': 'Project Name',
      'hi': '',
      'zh_Hans': '',
    },
    'aafwch2c': {
      'en': 'Objectives',
      'hi': '',
      'zh_Hans': '',
    },
    '1nxgjc38': {
      'en': 'Objectives',
      'hi': '',
      'zh_Hans': '',
    },
    'xwoqmvzh': {
      'en': 'Summary',
      'hi': '',
      'zh_Hans': '',
    },
    'ir4b50f0': {
      'en': 'Summary',
      'hi': '',
      'zh_Hans': '',
    },
    '59nkjt7m': {
      'en': 'Start Date',
      'hi': '',
      'zh_Hans': '',
    },
    '99428fbz': {
      'en': 'Start Date',
      'hi': '',
      'zh_Hans': '',
    },
    '5x53dp4q': {
      'en': 'End Date',
      'hi': '',
      'zh_Hans': '',
    },
    'x18ji5df': {
      'en': 'End Date',
      'hi': '',
      'zh_Hans': '',
    },
    'ibzzsxrj': {
      'en': 'Status',
      'hi': '',
      'zh_Hans': '',
    },
    '8stqnxpj': {
      'en': 'Search...',
      'hi': '',
      'zh_Hans': '',
    },
    'g83chd03': {
      'en': 'Complete',
      'hi': '',
      'zh_Hans': '',
    },
    'xqdqy2ln': {
      'en': 'Overdue',
      'hi': '',
      'zh_Hans': '',
    },
    'ez5trbjo': {
      'en': 'Not Started',
      'hi': '',
      'zh_Hans': '',
    },
    'wrr693fj': {
      'en': 'In Progress',
      'hi': '',
      'zh_Hans': '',
    },
    'eam6woqp': {
      'en': 'Cancelled',
      'hi': '',
      'zh_Hans': '',
    },
    'xvynn8ff': {
      'en': 'Incomplete',
      'hi': '',
      'zh_Hans': '',
    },
    'i3dgudnu': {
      'en': 'Client Name',
      'hi': '',
      'zh_Hans': '',
    },
    '5kdlzofb': {
      'en': 'Client Name',
      'hi': '',
      'zh_Hans': '',
    },
    'btkz7saw': {
      'en': 'Budget',
      'hi': '',
      'zh_Hans': '',
    },
    'n5br5c2d': {
      'en': 'Budget',
      'hi': '',
      'zh_Hans': '',
    },
    '5g2q0iy1': {
      'en': 'Known issues',
      'hi': '',
      'zh_Hans': '',
    },
    'r1jnvov3': {
      'en': 'Known Issues',
      'hi': '',
      'zh_Hans': '',
    },
    'to7de3sz': {
      'en': 'Dependencies',
      'hi': '',
      'zh_Hans': '',
    },
    'wk1wf6fb': {
      'en': 'Dependencies',
      'hi': '',
      'zh_Hans': '',
    },
    'rhtrzawl': {
      'en': 'Comments',
      'hi': '',
      'zh_Hans': '',
    },
    '0zwio45q': {
      'en': 'Comments',
      'hi': '',
      'zh_Hans': '',
    },
    'y25e19f4': {
      'en': 'Create Project',
      'hi': '',
      'zh_Hans': '',
    },
    'v4ioio0i': {
      'en': 'Create Project',
      'hi': '',
      'zh_Hans': '',
    },
    '334k6pty': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // CustomCodeImplementation
  {
    '1e69r3ql': {
      'en': 'Events',
      'hi': '',
      'zh_Hans': '',
    },
    'rlsi0uwr': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // VideoPlayerPage
  {
    'v8p8va09': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // YoutubePlayPage
  {
    's04iu6qc': {
      'en': 'Page Title',
      'hi': '',
      'zh_Hans': '',
    },
    'hk08vqfd': {
      'en': 'Home',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // eventListTile
  {
    'id0zj6pz': {
      'en': ' • ',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // eventCardComponent
  {
    'ont793ie': {
      'en': ' : ',
      'hi': '',
      'zh_Hans': '',
    },
    'eckvt2db': {
      'en': 'Rs.',
      'hi': '',
      'zh_Hans': '',
    },
  },
  // Miscellaneous
  {
    '3n0d0hru': {
      'en': 'Option 1',
      'hi': '',
      'zh_Hans': '',
    },
    'w4fhxj02': {
      'en': 'Option 2',
      'hi': '',
      'zh_Hans': '',
    },
    'kmvnrwqz': {
      'en': 'Option 3',
      'hi': '',
      'zh_Hans': '',
    },
    '4l2a9838': {
      'en': 'Select...',
      'hi': '',
      'zh_Hans': '',
    },
    'jhnhl2pq': {
      'en': 'Search...',
      'hi': '',
      'zh_Hans': '',
    },
    'h1su1ek8': {
      'en': 'Option 1',
      'hi': '',
      'zh_Hans': '',
    },
    'tl1ngzs1': {
      'en': 'Option 2',
      'hi': '',
      'zh_Hans': '',
    },
    'ij6vdslh': {
      'en': 'Option 3',
      'hi': '',
      'zh_Hans': '',
    },
    '3qrs3yn2': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'my2dowxl': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '633b34sn': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'vvqf43d2': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '8fpxrhqt': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'ato5l4mo': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '5019qn1c': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'n3peri4m': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '242io7mm': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '69cfp50t': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'kuxytd5k': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '7u95039g': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'ap3lov1b': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'c2nd2qx0': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'xsqhvqt4': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'aq5kydtb': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '9ogcicvw': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'uye3hjrk': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'bcic3cqs': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'xv1ywk6b': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '1atfgj1v': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '9d4oe2k8': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '5eyohw4w': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    '8qbjjz54': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'ppvdzjqf': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'fzyyzyk4': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
    'mnrml2zs': {
      'en': '',
      'hi': '',
      'zh_Hans': '',
    },
  },
].reduce((a, b) => a..addAll(b));
