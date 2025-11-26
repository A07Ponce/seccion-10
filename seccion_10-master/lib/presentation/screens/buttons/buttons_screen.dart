import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {
  static const String name = 'buttons_screen';

  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons Screen')),
      body: const _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () => context.pop(),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//                              BUTTONS VIEW
// ---------------------------------------------------------------------------

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            // ---------------------- Elevated Buttons ----------------------
            ElevatedButton(onPressed: () {}, child: const Text('Elevated')),

            const ElevatedButton(
              onPressed: null,
              child: Text('Elevated Disabled'),
            ),

            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.access_alarm_rounded),
              label: const Text('Elevated Icon'),
            ),

            // ---------------------- Filled Buttons ----------------------
            FilledButton(onPressed: () {}, child: const Text('Filled')),

            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.import_contacts),
              label: const Text('Filled Icon'),
            ),

            // ---------------------- Outlined Buttons ----------------------
            OutlinedButton(onPressed: () {}, child: const Text('Outlined')),

            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.terminal),
              label: const Text('Outlined Icon'),
            ),

            // ---------------------- Text Buttons ----------------------
            TextButton(onPressed: () {}, child: const Text('Text')),

            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.integration_instructions_outlined),
              label: const Text('Text Icon'),
            ),

            // ---------------------- Custom Button ----------------------
            const CustomButton(),

            // ---------------------- Icon Buttons ----------------------
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add_ic_call_rounded),
            ),

            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.insert_chart_outlined_outlined),
              style: ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(colors.primary),
                iconColor: const MaterialStatePropertyAll(Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//                              CUSTOM BUTTON
// ---------------------------------------------------------------------------

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: Material(
        color: colors.primary,
        elevation: 3,
        shadowColor: colors.primary.withOpacity(0.4),
        child: InkWell(
          onTap: () {},
          splashColor: Colors.white.withOpacity(0.15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            child: const Text(
              'hola',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
