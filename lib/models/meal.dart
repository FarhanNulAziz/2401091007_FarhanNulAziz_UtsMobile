class Meal {
  final String id;
  final String name;
  final String thumbnail;

  final String? category;
  final String? area;
  final String? instructions;
  final List<String>? ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category,
    this.area,
    this.instructions,
    this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnail: json['strMealThumb'],
    );
  }

  factory Meal.detailFromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      var ing = json['strIngredient$i'];
      var mea = json['strMeasure$i'];

      if (ing != null && ing.toString().trim().isNotEmpty) {
        ingredients.add("$ing - $mea");
      }
    }

    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnail: json['strMealThumb'],
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      ingredients: ingredients,
    );
  }
}