import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiColorRipple(),
    );
  }
}

class MultiColorRipple extends StatefulWidget {
  const MultiColorRipple({super.key});

  @override
  State<MultiColorRipple> createState() => _MultiColorRippleState();
}

class _MultiColorRippleState extends State<MultiColorRipple>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  late Animation<double> _opacityAnimation;

  final List<double> radii = [60,120, 180, 240, 300,360];
  final List<Color> colors = [
    Colors.grey,
    Colors.limeAccent,
    Colors.yellowAccent,
    Colors.lightGreenAccent,
    Colors.greenAccent,
    Colors.orangeAccent,
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _sizeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _opacityAnimation = Tween(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Ripple Animation"),
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                for (int i = radii.length - 1; i >= 0; i--)
                  Container(
                    width: radii[i] * _sizeAnimation.value,
                    height: radii[i] * _sizeAnimation.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors[i].withOpacity(
                        _opacityAnimation.value,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
