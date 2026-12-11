import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/data/especies_data.dart';
import 'package:cerradovivo/models/avistamento.dart';
import 'package:cerradovivo/models/especie.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';

class NovoAvistamentoPage extends StatefulWidget {
  const NovoAvistamentoPage({super.key});

  @override
  State<NovoAvistamentoPage> createState() => _NovoAvistamentoPageState();
}

class _NovoAvistamentoPageState extends State<NovoAvistamentoPage> {
  final _formKey = GlobalKey<FormState>();
  final _localController = TextEditingController();
  final _dataController = TextEditingController();
  Especie? _especie;
  DateTime? _data;
  int _quantidade = 1;

  static final _primeiraData = DateTime(2000);

  @override
  void dispose() {
    _localController.dispose();
    _dataController.dispose();
    super.dispose();
  }

  String _formatarData(DateTime d) {
    String dois(int n) => n.toString().padLeft(2, '0');
    return '${dois(d.day)}/${dois(d.month)}/${d.year}';
  }

  Future<void> _selecionarData() async {
    final hoje = DateTime.now();
    final escolhida = await showDatePicker(
      context: context,
      initialDate: _data ?? hoje,
      firstDate: _primeiraData,
      lastDate: hoje,
      helpText: 'Data do avistamento',
    );

    if (escolhida == null || !mounted) return;

    setState(() {
      _data = escolhida;
      _dataController.text = _formatarData(escolhida);
    });
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    // Combina o dia escolhido com o horário atual, já que o app
    // também exibe hora e minuto em Avistamento.dataFormatada.
    final agora = DateTime.now();
    final dia = _data!;

    context.read<AvistamentoProvider>().adicionar(
          Avistamento(
            especie: _especie!,
            local: _localController.text.trim(),
            quantidade: _quantidade,
            data: DateTime(dia.year, dia.month, dia.day, agora.hour, agora.minute),
          ),
        );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Avistamento registrado com sucesso.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Avistamento')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<Especie>(
              initialValue: _especie,
              decoration: const InputDecoration(
                labelText: 'Espécie',
                border: OutlineInputBorder(),
              ),
              items: especiesCerrado
                  .map((e) => DropdownMenuItem(value: e, child: Text(e.nome)))
                  .toList(),
              onChanged: (value) => setState(() => _especie = value),
              validator: (value) =>
                  value == null ? 'Selecione uma espécie' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _localController,
              decoration: const InputDecoration(
                labelText: 'Local',
                hintText: 'Ex.: Parque Nacional da Chapada dos Veadeiros',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.trim().length < 3
                  ? 'Informe o local (mínimo 3 caracteres)'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _dataController,
              readOnly: true,
              onTap: _selecionarData,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: const InputDecoration(
                labelText: 'Data do avistamento',
                hintText: 'dd/mm/aaaa',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_today),
              ),
              validator: (_) {
                final data = _data;
                if (data == null) return 'Selecione a data do avistamento';
                if (data.isBefore(_primeiraData)) {
                  return 'Data muito antiga';
                }
                if (data.isAfter(DateUtils.dateOnly(DateTime.now()))) {
                  return 'A data não pode ser no futuro';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Quantidade'),
                IconButton(
                  tooltip: 'Diminuir',
                  onPressed: _quantidade > 1
                      ? () => setState(() => _quantidade--)
                      : null,
                  icon: const Icon(Icons.remove),
                ),
                Text(
                  '$_quantidade',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                IconButton(
                  tooltip: 'Aumentar',
                  onPressed: () => setState(() => _quantidade++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _salvar,
              icon: const Icon(Icons.save),
              label: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}