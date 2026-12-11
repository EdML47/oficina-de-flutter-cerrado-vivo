import 'package:cerradovivo/pages/novo_avistamento_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/especies_page.dart';
import 'pa'
import 'package:cerradovivo/pages/clima_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _abrir(BuildContext context, Widget pagina){
    Navigator.push(context, MaterialPageRoute(builder: (_) => pagina));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cerrado Vivo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              const Icon(Icons.park, size:96, color: Color(0x00ff6b8b)),
              const SizedBox(height: 16),
              Text(
                'Conheça o Cerrado e suas espécies!',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ), // Text
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _abrir(context, const EspeciesPage()),
                icon: const Icon(Icons.search),
                label: const Text('Explorar Espécies'),
              )
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: () => _abrir(context, const NovoAvistamentoPage()),
                icon: const Icon(Icons.add )
              ),



              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _abrir(context, const ClimaPage()),
                icon: const Icon(Icons.),
              )
            ],
          ),
        ),
      ),
    );
  }
}
