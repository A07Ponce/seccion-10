import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);
}

// ---- SLIDES DE VIDEOJUEGOS ----
final slides = <SlideInfo>[
  SlideInfo(
    'Los inicios del gaming',
    'Pong y Atari marcaron el nacimiento de una industria que cambiaría el mundo.',
    'https://cdn.mos.cms.futurecdn.net/xQmFxCSLFhkDbYG4m6E5x3.png',
  ),
  SlideInfo(
    'La revolución de los 90',
    'Mario, Sonic y el inicio de las consolas 3D llevaron la diversión a otro nivel.',
    'https://m.media-amazon.com/images/I/61lknhI0gQL._AC_UF894,1000_QL80_.jpg',
  ),
  SlideInfo(
    'La era moderna',
    'PlayStation, Xbox y el gaming online transformaron el entretenimiento global.',
    'https://cdn.cs.1worldsync.com/logo/content/xbox2023/es/XboxWirelessController-CarbonBlack.png',
  ),
];

class AppTutorialScreen extends StatefulWidget {
  static const name = 'tutorial_screen';

  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  final PageController pageviewController = PageController();
  bool endReached = false;

  @override
  void initState() {
    super.initState();
    pageviewController.addListener(() {
      final page = pageviewController.page ?? 0;
      if (!endReached && page >= (slides.length - 1.5)) {
        setState(() => endReached = true);
      }
    });
  }

  @override
  void dispose() {
    pageviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF2F5FF), Color(0xFFEAF0FF), Color(0xFFDDE7FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            PageView(
              controller: pageviewController,
              physics: const BouncingScrollPhysics(),
              children: slides
                  .map(
                    (s) => _Slide(
                      title: s.title,
                      caption: s.caption,
                      imageUrl: s.imageUrl,
                    ),
                  )
                  .toList(),
            ),

            // Botón "Salir" → navega a la pantalla de inicio
            Positioned(
              right: 20,
              top: 50,
              child: FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Salir'),
              ),
            ),

            // Botón "Comenzar" animado al final → navega a la pantalla de inicio
            if (endReached)
              Positioned(
                bottom: 30,
                right: 30,
                child: FadeInRight(
                  from: 15,
                  delay: const Duration(milliseconds: 700),
                  child: FilledButton(
                    onPressed: () => context.go('/'),
                    child: const Text('Comenzar'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ------------------------ SLIDE -------------------------
class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageUrl;

  const _Slide({
    required this.title,
    required this.caption,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.headlineMedium!.copyWith(
      color: Colors.black,
      fontWeight: FontWeight.bold,
    );

    final captionStyle = Theme.of(
      context,
    ).textTheme.bodyLarge!.copyWith(color: Colors.black87, height: 1.4);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.network(
              imageUrl,
              height: 210,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const SizedBox(
                  height: 180,
                  child: Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.error, size: 90, color: Colors.red),
            ),
          ),
          const SizedBox(height: 35),
          Text(title, style: titleStyle, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text(caption, style: captionStyle, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
