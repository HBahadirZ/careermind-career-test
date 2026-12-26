import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'web_banner_ad.dart';

/// [Scaffold] with a bottom AdSense banner on web when configured.
class WebAdScaffold extends StatelessWidget {
  const WebAdScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.backgroundColor,
    this.floatingActionButton,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Color? backgroundColor;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      return Scaffold(
        appBar: appBar,
        backgroundColor: backgroundColor,
        floatingActionButton: floatingActionButton,
        body: body,
      );
    }

    return Scaffold(
      appBar: appBar,
      backgroundColor: backgroundColor,
      floatingActionButton: floatingActionButton,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: body),
          const Padding(
            padding: EdgeInsets.only(top: 8, bottom: 8),
            child: WebBannerAd(),
          ),
        ],
      ),
    );
  }
}
