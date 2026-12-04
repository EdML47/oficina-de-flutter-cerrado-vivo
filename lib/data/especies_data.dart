// especies_data.dart

import 'package:cerradovivo/lib/models/especie.dart';

const List<Especie> especiesCerrado = [
  Especie(
    nome: 'Lobo-guará',
    nomeCientifico: 'Chrysocyon brachyurus',
    tipo: TipoEspecie.fauna,
    status: 'VU',
    descricao: 'O lobo-guará é o maior canídeo da América do Sul, cor'
  ),
  Especie(
    nome: 'Arara-azul',
    nomeCientifico: 'Handroanthus albus',
    tipo: TipoEspecie.flora,
    status: 'LC',
    descricao: 'O ipê-amarelo é uma árvore nativa do cerrado, famosa'
  ),
  Especie(
    nome: '',
    nomeCientifico: '',
    tipo: '',
    status: '',
    descricao: ''
  )
];