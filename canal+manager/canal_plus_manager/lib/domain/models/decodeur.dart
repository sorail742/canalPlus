class Decodeur {
  final int id;
  final String numeroSerie;
  final String modele;
  final bool enStock;

  Decodeur({
    required this.id,
    required this.numeroSerie,
    required this.modele,
    this.enStock = true,
  });
}
