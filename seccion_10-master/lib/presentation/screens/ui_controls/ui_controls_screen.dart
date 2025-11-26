import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {
  static const name = 'ui_controls_screen';

  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F2FB), // Fondo claro suave MJ
      appBar: AppBar(
        backgroundColor: Color(0xFF6A0DAD), // Morado MJ
        title: const Text(
          'Panel Gamer • MJ Edition',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: const _UiControlsView(),
    );
  }
}

class _UiControlsView extends StatefulWidget {
  const _UiControlsView();

  @override
  State<_UiControlsView> createState() => _UiControlsViewState();
}

enum Transportation { car, plane, boat, submarine }

class _UiControlsViewState extends State<_UiControlsView> {
  bool isDeveloper = true;
  Transportation selectedTransportation = Transportation.car;

  bool wantsBreakfast = false;
  bool wantsLunch = false;
  bool wantsDinner = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // ⭐ Modo Gamer Pro
        _card(
          child: SwitchListTile(
            title: const Text(
              'Modo Gamer Pro',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Activa tu rendimiento máximo'),
            activeColor: Color(0xFF6A0DAD), // Morado MJ
            value: isDeveloper,
            onChanged: (value) => setState(() => isDeveloper = value),
          ),
        ),

        const SizedBox(height: 18),

        // ⭐ Transporte favorito gamer
        _card(
          child: ExpansionTile(
            iconColor: Color(0xFF6A0DAD),
            collapsedIconColor: Color(0xFF6A0DAD),
            title: const Text(
              'Transporte en videojuegos',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('$selectedTransportation'),
            childrenPadding: const EdgeInsets.only(bottom: 12),
            children: [
              _radioTile(
                title: 'Auto deportivo (GTA / Forza)',
                subtitle: 'Velocidad pura',
                value: Transportation.car,
              ),
              _radioTile(
                title: 'Avión de combate (Warzone)',
                subtitle: 'Domina los cielos',
                value: Transportation.plane,
              ),
              _radioTile(
                title: 'Barco pirata (Sea of Thieves)',
                subtitle: 'Explora el océano',
                value: Transportation.boat,
              ),
              _radioTile(
                title: 'Submarino futurista (Subnautica)',
                subtitle: 'Aventúrate bajo el mar',
                value: Transportation.submarine,
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // ⭐ Comidas gamer
        _card(
          child: _checkboxTile(
            title: 'Desayuno Gamer',
            subtitle: 'Energía para las partidas de la mañana',
            value: wantsBreakfast,
            onChange: (v) => setState(() => wantsBreakfast = v!),
          ),
        ),
        _card(
          child: _checkboxTile(
            title: 'Power-Up Lunch',
            subtitle: 'Comida rápida y lista para seguir jugando',
            value: wantsLunch,
            onChange: (v) => setState(() => wantsLunch = v!),
          ),
        ),
        _card(
          child: _checkboxTile(
            title: 'Cena ligera para maratón',
            subtitle: 'Snacks para sesiones largas',
            value: wantsDinner,
            onChange: (v) => setState(() => wantsDinner = v!),
          ),
        ),
      ],
    );
  }

  // Tarjetas estilo Michael Jackson
  Widget _card({required Widget child}) {
    return Card(
      elevation: 5,
      shadowColor: Colors.purple.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: child,
    );
  }

  // Radio Option estilo MJ
  Widget _radioTile({
    required String title,
    required String subtitle,
    required Transportation value,
  }) {
    return RadioListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      value: value,
      groupValue: selectedTransportation,
      activeColor: Color(0xFFFF4EC7), // Rosa brillante MJ
      onChanged: (v) => setState(() => selectedTransportation = v!),
    );
  }

  // Checkbox estilo MJ
  Widget _checkboxTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool?) onChange,
  }) {
    return CheckboxListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      value: value,
      activeColor: Color(0xFFFF4EC7),
      onChanged: onChange,
    );
  }
}
