import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

const _welcomeMascotAsset = 'assets/mascot-animation.json';

/// The mascot animation shown at the top of the welcome page.
class WelcomeMascot extends StatefulWidget {
  const WelcomeMascot({this.played = false, super.key});

  static const size = 300.0;
  static const compactSize = 120.0;

  final bool played;

  @override
  WelcomeMascotState createState() => WelcomeMascotState();
}

class WelcomeMascotState extends State<WelcomeMascot>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this);
  bool _finished = false;

  void finish() {
    _finished = true;
    _controller.stop();
    _controller.value = 1;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onLoaded(LottieComposition composition) {
    if (!mounted) return;

    _controller.duration = composition.duration;
    if (widget.played || _finished || MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: WelcomeMascot.size,
      child: Lottie.asset(
        _welcomeMascotAsset,
        backgroundLoading: true,
        controller: _controller,
        animate: false,
        onLoaded: _onLoaded,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
      ),
    );
  }
}
