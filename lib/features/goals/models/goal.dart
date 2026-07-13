class Goal {
  final String name;
  final String srok;
  double toptoSumma; // топтолгон сан
  final double kerekSumaa; // керек сан

  Goal({
    required this.name,
    required this.srok,
    required this.toptoSumma,
    required this.kerekSumaa,
  });

  bool get isCompleted => toptoSumma >= kerekSumaa;
}
