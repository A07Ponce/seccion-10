import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const name = 'snackbar_screen';

  const SnackbarScreen({super.key});

  // ------------------------ SNACKBAR ------------------------
  void showCustomSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();

    final snackbar = SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.deepPurple.withOpacity(0.9),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      content: const Text(
        '🎮 Mundo Gamer: ¡Bienvenido al nivel 1! 👾',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      action: SnackBarAction(
        label: 'OK',
        textColor: Colors.white,
        onPressed: () {},
      ),
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }

  // ------------------------ DIÁLOGO ------------------------
  void openDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          '¿Te gustan los videojuegos?',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Los videojuegos se han convertido en una de las formas de entretenimiento '
          'más importantes del mundo. No solo ofrecen diversión, sino que también '
          'impulsan la creatividad, mejoran la concentración y permiten conectar '
          'con personas de todas partes del planeta.',
          textAlign: TextAlign.justify,
        ),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('No mucho'),
          ),
          FilledButton(
            onPressed: () => context.pop(),
            child: const Text('¡Sí!'),
          ),
        ],
      ),
    );
  }

  // ------------------------ PANTALLA PRINCIPAL ------------------------
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Snackbars y Diálogos'), elevation: 2),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ---------- ABOUT DIALOG BUTTON ----------
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  applicationName: "Información de la app 🎮",
                  applicationVersion: "v1.0",
                  children: const [
                    SizedBox(height: 10),
                    Text(
                      "Los videojuegos han evolucionado desde simples gráficos "
                      "pixelados hasta mundos virtuales impresionantes con historias "
                      "profundas y experiencias inmersivas. Forman parte fundamental "
                      "de la cultura moderna, influenciando el arte, la música "
                      "y la tecnología.",
                      textAlign: TextAlign.justify,
                    ),
                  ],
                );
              },
              child: const Text('Licencias usadas'),
            ),

            const SizedBox(height: 15),

            // ---------- OPEN DIALOG BUTTON ----------
            FilledButton.tonal(
              onPressed: () => openDialog(context),
              child: const Text('Mostrar diálogo'),
            ),
          ],
        ),
      ),

      // ------------------------ FAB SNACKBAR ------------------------
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: colors.primary,
        label: const Text('Mostrar Snackbar'),
        icon: const Icon(Icons.sports_esports_outlined),
        onPressed: () => showCustomSnackbar(context),
      ),
    );
  }
}
