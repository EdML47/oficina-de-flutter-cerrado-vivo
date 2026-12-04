import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const CerradoVivoApp
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cerrado Vivo')),
      body: SafeAtea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              const Icon(Icons.park, size:96, color: Color(0xFF6B8B
              const SizedBox(height: 16),
              Text(
                'Conheça o Cerrado e suas espécies!',
                stye: Theme.of(context).textTheme.headlineSmall,
                testAlign: TextAlign.center,
              ), // Text
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

  const HomePage({sup
