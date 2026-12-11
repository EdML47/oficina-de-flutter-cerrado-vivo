class Cidade {
  final String nome;
  final String uf;
  final double latitude;
  final double longitude;

  const Cidade({
    required this.nome,
    required this.uf,
    required this.latitude,
    required this.longitude,
  });

  String get rotulo => '$nome-$uf';
}

const cidadesClima = <Cidade>[
  Cidade(nome: 'Brasília', uf: 'DF', latitude: -15.78, longitude: -47.93),
  Cidade(nome: 'Goiânia', uf: 'GO', latitude: -16.68, longitude: -49.25),
  Cidade(nome: 'Cuiabá', uf: 'MT', latitude: -15.60, longitude: -56.10),
  Cidade(nome: 'Palmas', uf: 'TO', latitude: -10.18, longitude: -48.33),
  Cidade(nome: 'Campo Grande', uf: 'MS', latitude: -20.47, longitude: -54.62),
];