import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../device_identity/device_identity_provider.dart';
import '../settings/app_settings.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  bool _consent = true;
  bool _finishing = false;

  static const _last = 3;

  @override
  void initState() {
    super.initState();
    // Create & persist the Device UUID on the very first launch.
    ref.read(deviceIdentityProvider);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (_page < _last) {
      await _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      return;
    }
    setState(() => _finishing = true);
    await ref.read(deviceIdentityProvider.future); // ensure UUID is saved
    await ref.read(settingsProvider.notifier).completeOnboarding(cloudConsent: _consent);
  }

  @override
  Widget build(BuildContext context) {
    final identity = ref.watch(deviceIdentityProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                children: [
                  const _Slide(
                    icon: Icons.storage_rounded,
                    title: 'Understand your storage',
                    body: 'Smart Storage Analyzer builds a private index of the '
                        'files Android lets this app see, so you can find large '
                        'and forgotten files fast.',
                  ),
                  const _Slide(
                    icon: Icons.lock_outline_rounded,
                    title: 'Metadata only',
                    body: 'The app records file name, size, type and dates. '
                        'It never uploads the contents of your files, and it '
                        'works fully offline.',
                  ),
                  _Slide(
                    icon: Icons.fingerprint_rounded,
                    title: 'Your installation ID',
                    body: 'A random ID identifies this installation. It uses no '
                        'IMEI, MAC address, serial number or advertising ID.',
                    extra: identity.when(
                      data: (d) => SelectableText(
                        d.uuid,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontFamily: 'monospace'),
                      ),
                      loading: () => const CircularProgressIndicator(),
                      error: (e, _) => Text('Error: $e'),
                    ),
                  ),
                  _Slide(
                    icon: Icons.cloud_sync_rounded,
                    title: 'Optional cloud sync',
                    body: 'You can sync file metadata to your own server so '
                        'multiple devices can be managed. This is off unless '
                        'you choose it, and can be changed in Settings.',
                    extra: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Allow metadata sync'),
                      value: _consent,
                      onChanged: (v) => setState(() => _consent = v),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i <= _last; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.all(4),
                    width: i == _page ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page ? cs.primary : cs.outlineVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                onPressed: _finishing ? null : _next,
                child: Text(_page == _last ? 'Get started' : 'Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({required this.icon, required this.title, required this.body, this.extra});
  final IconData icon;
  final String title;
  final String body;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: cs.primaryContainer,
            child: Icon(icon, size: 48, color: cs.onPrimaryContainer),
          ),
          const SizedBox(height: 32),
          Text(title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text(body, textAlign: TextAlign.center),
          if (extra != null) ...[const SizedBox(height: 24), extra!],
        ],
      ),
    );
  }
}
