import 'package:flutter/material.dart';

//Essa classe representa os dados de um produto
//Ela não desenha nada na tela

class Cidade {
  final String nome;
  final String temperatura;
  final String clima;
  final IconData icone;

  Cidade(
    this.nome,
    this.temperatura,
    this.clima,
    this.icone,
  );
}
