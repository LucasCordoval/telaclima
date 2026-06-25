import 'package:flutter/material.dart';

import '../models/cidade_clima.dart';
import 'cidade_card.dart';

//Widget responsavel pela area do produto
//Ele não decide se é celular, tablet ou pc
//Ele apenas recebe as informações

class AreaCidades extends StatelessWidget {
  final List<Cidade> cidades;
  final int colunas;
  final double alturaCard;

  const AreaCidades({
    super.key,
    required this.cidades,
    required this.colunas,
    required this.alturaCard,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cilma',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cidades.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: colunas,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: alturaCard,
          ),
          itemBuilder: (context, index) {
            final cidade = cidades[index];

            return CidadeCard(
              nome: cidade.nome,
              temperatura: cidade.temperatura,
              clima: cidade.clima,
              icone: cidade.icone,
            );
          },
        ),
      ],
    );
  }
}
