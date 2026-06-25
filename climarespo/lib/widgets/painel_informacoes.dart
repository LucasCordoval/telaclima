import 'package:flutter/material.dart';
import 'package:climarespo/models/cidade_clima.dart';

class ResumoClima extends StatelessWidget {
  final List<Cidade> cidades;

  const ResumoClima({
    super.key,
    required this.cidades,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.indigo.shade50,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Informações Extras',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Divider(),
            Text(
              'Umidade: 65% \nVento: 12 km/h \nSensação térmica: 30°C \nNascer do sol: 06:10',
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.cloud),
              label: const Text('Atualizar clima'),
            ),
          ],
        ),
      ),
    );
  }
}
