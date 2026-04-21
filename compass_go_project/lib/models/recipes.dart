class Recipe {
  final String outputId;
  final String blueprintId;
  final Map<String, int> materials;

  Recipe({
    required this.outputId,
    required this.blueprintId,
    required this.materials,
  });
}
