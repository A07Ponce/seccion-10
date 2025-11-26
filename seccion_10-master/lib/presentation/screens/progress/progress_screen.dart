import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  static const name = 'progress_screen';

  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Progress Indicators'), elevation: 3),
      body: _ProgressView(colors: colors),
    );
  }
}

// ---------------------------------------------------------------------------
//                                VIEW
// ---------------------------------------------------------------------------

class _ProgressView extends StatelessWidget {
  final ColorScheme colors;

  const _ProgressView({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // ------------------ TÍTULO PRINCIPAL ------------------
          Text(
            'Estado de Progreso',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'Indicadores visuales y animados',
            style: TextStyle(fontSize: 15, color: Colors.grey[600]),
          ),

          const SizedBox(height: 30),

          // ------------------ TARJETA 1 ------------------
          _buildCard(
            title: 'Indicador Circular',
            subtitle: 'Carga indefinida',
            child: CircularProgressIndicator(
              strokeWidth: 4,
              color: colors.primary,
              backgroundColor: Colors.black12,
            ),
          ),

          const SizedBox(height: 30),

          // ------------------ TARJETA 2 ------------------
          _buildCard(
            title: 'Indicadores Controlados',
            subtitle: 'Circular y lineal con avance animado',
            child: const _ControlledProgresIndicator(),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------------
  //                        TARJETA REUTILIZABLE
  // -------------------------------------------------------------------------
  Widget _buildCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            spreadRadius: 1,
            color: Colors.black12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//                     INDICADOR CONTROLADO (ANIMADO)
// ---------------------------------------------------------------------------

class _ControlledProgresIndicator extends StatelessWidget {
  const _ControlledProgresIndicator();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return StreamBuilder(
      stream: Stream.periodic(
        const Duration(milliseconds: 300),
        (value) => (value * 2) / 100,
      ).takeWhile((value) => value < 100),
      builder: (context, snapshot) {
        final progressValue = snapshot.data ?? 0;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                value: progressValue,
                strokeWidth: 4,
                color: colors.primary,
                backgroundColor: Colors.black12,
              ),
              const SizedBox(width: 25),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progressValue,
                    minHeight: 12,
                    color: colors.primary,
                    backgroundColor: Colors.black12,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
