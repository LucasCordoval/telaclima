import 'package:flutter/material.dart';

import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/cidade_card.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  @override
  Widget build(BuildContext context) {
    final larguraTela = MediaQuery.of(context).size.width;
    //MediaQuery - Pegar informações da tela inteira

    final cidades = [
      Cidade(
        "Belo Horizonte",
        "28°C",
        "Ensolarado",
        Icons.sunny
      ),
      Cidade(
        "Curitiba",
        "17°C",
        "Chuvoso",
        Icons.cloud
      ),
      Cidade(
        "São Paulo",
        "22°C",
        "Nublado",
        Icons.cloud_circle
      ),
      Cidade(
        "Salvador",
        "2°C",
        "Frio",
        Icons.icecream
      ),
      Cidade(
        "Recife",
        "35°C",
        "Quente",
        Icons.hot_tub
      ),
      Cidade(
        "Maceio",
        "14°C",
        "Vento Forte",
        Icons.wind_power
      ),
      Cidade("Rio de Janeiro", "32°C", "Ensolarado", Icons.wb_sunny),
      Cidade("São Joaquim", "15°C", "Tempestade ", Icons.thunderstorm)
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        //LayoutBuilder permite descobrir o espaço disponivel para o body
        //Com isso conseguimos mudar o layout dependendo da largura

        builder: (context, constraints) {
          final largura = constraints.maxWidth;
          //Largura disponivel para o conteúdo

          final celular = largura < 600;
          final tablet = largura >= 600 && largura < 900;
          final desktop = largura >= 900;

          //Define quantas colunas o GridView terá
          final colunas = celular
              ? 1
              : tablet
                  ? 2
                  : 4;
          //Define quanto de altura tera
          final alturaCard = celular
              ? 230.0
              : tablet
                  ? 220.0
                  : 260.0;
          String mensagem = "";
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  celular
                      ? 'Modo celular'
                      : tablet
                          ? 'Modo tablet'
                          : 'Modo desktop',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text('Largura atual: ${larguraTela.toStringAsFixed(0)} px'),
                const SizedBox(height: 20),
                AspectRatio(
                  //Mantém uma proporção no banner, isso evita que o banner fique deformado
                  aspectRatio:
                      celular ? 16 / 9 : 16 / 5, //16 de largura e 9 de altura
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.indigo,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Center(
                      child: FittedBox(
                        //Ajusta o texto para caber no espaço disponivel
                        child: Text(
                          '☀️ Clima Agora \nConfira as condições do tempo em diversas cidades.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                //AspectRatio acaba aqui
                const SizedBox(height: 20),
                const Text(
                  'Categorias',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Wrap(
                  //Wrap funciona parecido com uma row , mas quando os itens não cabem na linha ele quebra para a próxima linha
                  spacing: 10, //Espaço horizontal entre Chips
                  runSpacing: 10, //Espaço vertical entre Chips
                  children: [
                    Chip(label: Text('Ensolarado')),
                    Chip(label: Text('Chuvoso')),
                    Chip(label: Text('Frio')),
                    Chip(label: Text('Quente')),
                    Chip(label: Text('Nublado')),
                    Chip(label: Text('Vento Forte')),
                    Chip(label: Text('Tempestade')),
                  ],
                ),
                const SizedBox(height: 25),

                if (desktop) //Se for desktop usamos row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: AreaCidades(
                          cidades: cidades,
                          colunas: colunas,
                          alturaCard: alturaCard,
                        ),
                      ),
                      Text("🌎 Dados climáticos atualizados em tempo real."),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 1,
                        child: ResumoClima(
                          cidades: cidades,
                        ),
                      ),
                    ],
                  ),
                if (celular) //Se for desktop usamos row
                  Column(
                    children: [
                      AreaCidades(
                        //Componente criado
                        cidades: cidades.take(4).toList(),
                        colunas: colunas,
                        alturaCard: alturaCard,
                      ),
                      const SizedBox(height: 20),
                      ResumoClima(
                        cidades: cidades,
                      ), //Componente criado
                    ],
                  ),
                if (tablet)
                  Column(
                    children: [
                      ElevatedButton(
                        onPressed: null,
                        child: const Text('Ver previsão para 7 dias'),
                      ),
                      AreaCidades(
                        //Componente criado
                        cidades: cidades,
                        colunas: colunas,
                        alturaCard: alturaCard,
                      ),
                      const SizedBox(height: 20),
                      ResumoClima(
                        cidades: cidades,
                      ), //Componente criado
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
