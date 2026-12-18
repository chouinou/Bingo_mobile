import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
//Fichiers globaux d'importations pour définir les tailles des hauteurs et largeurs dans l'applications glabale.
// 1. Notifier global qui écoute la taille de l'écran sans BuildContext
final screenSizeProvider = NotifierProvider<ScreenSizeNotifier, Size>(
  ScreenSizeNotifier.new,
);

class ScreenSizeNotifier extends Notifier<Size> with WidgetsBindingObserver {
  @override
  Size build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(this));
    return _currentSize();
  }

  @override
  void didChangeMetrics() => state = _currentSize();

  Size _currentSize() {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    return view.physicalSize / view.devicePixelRatio;
  }
}

// 2. Vos providers globaux pour la largeur et la hauteur
final screenWidthProvider = Provider<double>((ref) {
  return ref.watch(screenSizeProvider).width;
});

final screenHeightProvider = Provider<double>((ref) {
  return ref.watch(screenSizeProvider).height;
});
