import 'dart:html' as html;

import 'package:flutter/material.dart';

import '../l10n/tr.dart';
import '../l10n/web_language.dart';

/// Below this width the links to the site are left out, so the title, language and download button fit.
const double _wide = 1000;

/// The logo and a title; the logo goes to the site's home page.
class SiteTitle extends StatelessWidget {
  const SiteTitle(this.title, {super.key});
  final String title;

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: WebLanguage.openHome,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/logo.png', height: 24),
              const SizedBox(width: 10),
              Flexible(
                child: Text(title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ),
            ],
          ),
        ),
      );
}

/// Links, language menu and download button, the same on both screens.
List<Widget> siteActions(BuildContext context) {
  final wide = MediaQuery.of(context).size.width >= _wide;
  final isEnglish = WebLanguage.current.value == 'en';
  const item = TextStyle(color: Colors.white);
  Widget link(String label, int section) => TextButton(
        onPressed: () => WebLanguage.openSection(section),
        child: Text(label,
            style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w500, fontSize: 14)),
      );
  return [
    if (wide) ...[
      link(tr('Features'), 0),
      const SizedBox(width: 8),
      link(tr('Indicators'), 1),
      const SizedBox(width: 8),
      link(tr('Exchanges'), 2),
      const SizedBox(width: 8),
      link(isEnglish ? 'Strategies' : tr('Guides'), 3),
      const SizedBox(width: 8),
    ],
    PopupMenuButton<String>(
      tooltip: tr('Language'),
      position: PopupMenuPosition.under,
      offset: const Offset(0, 8),
      color: const Color(0xFF1E293B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      initialValue: WebLanguage.current.value,
      onSelected: WebLanguage.pick,
      itemBuilder: (_) => [
        for (final entry in WebLanguage.names.entries)
          PopupMenuItem<String>(value: entry.key, child: Text(entry.value, style: item)),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.language, size: 18, color: Colors.white70),
            const SizedBox(width: 6),
            Text(wide ? WebLanguage.names[WebLanguage.current.value]! : WebLanguage.current.value.toUpperCase(),
                style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w500, fontSize: 14)),
          ],
        ),
      ),
    ),
    const SizedBox(width: 8),
    PopupMenuButton<String>(
      tooltip: tr('Download App'),
      position: PopupMenuPosition.under,
      offset: const Offset(0, 8),
      color: const Color(0xFF1E293B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (_) => [
        PopupMenuItem<String>(value: 'ios', child: Text(tr('iOS App (App Store)'), style: item)),
        PopupMenuItem<String>(value: 'android', child: Text(tr('Android App'), style: item)),
        PopupMenuItem<String>(value: 'windows', child: Text(tr('Windows App'), style: item)),
      ],
      onSelected: (String result) {
        const stores = {
          'ios': 'https://apps.apple.com/us/app/bitlogic-crypto-alert-screener/id6817704342',
          'android': 'https://play.google.com/store/apps/details?id=com.bitlogic.screener.pro',
          'windows': 'https://apps.microsoft.com/detail/9PGBXSLTP4DS',
        };
        html.window.open(stores[result]!, '_blank');
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: wide ? 20 : 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF00E676),
          borderRadius: BorderRadius.circular(50),
        ),
        child: wide
            ? Text(tr('Download Free ▾'),
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14))
            : const Icon(Icons.download, size: 18, color: Colors.black),
      ),
    ),
    SizedBox(width: wide ? 24 : 12),
  ];
}
