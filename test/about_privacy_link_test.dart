// Google Play requires a privacy policy link inside the app. Checks that the
// About sheet shows it and that tapping it opens the address registered in
// Play Console, also on a small phone and in landscape.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran/utils/app_bottom_sheet.dart';
import 'package:quran/views/widgets/about_bottom_sheet.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher_platform_interface/link.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

const policyUrl = 'https://sh0sh0.netlify.app/quran_privacy_policy';

class _FakeLauncher extends UrlLauncherPlatform {
  final opened = <String>[];
  PreferredLaunchMode? mode;

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    opened.add(url);
    mode = options.mode;
    return true;
  }
}

void main() {
  for (final size in const [Size(320, 568), Size(411, 891), Size(640, 320)]) {
    testWidgets('About shows and opens the privacy policy at $size',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final launcher = _FakeLauncher();
      UrlLauncherPlatform.instance = launcher;

      await tester.pumpWidget(MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showAppBottomSheet(
              context: context,
              builder: (_) => const AboutBottomSheet(),
            ),
            child: const Text('open'),
          ),
        ),
      ));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.text('Privacy Policy:'), findsOneWidget);
      await tester.ensureVisible(find.text(policyUrl));
      await tester.pumpAndSettle();
      await tester.tap(find.text(policyUrl));
      await tester.pumpAndSettle();

      expect(launcher.opened, [policyUrl]);
      expect(launcher.mode, PreferredLaunchMode.externalApplication);
    });
  }
}
