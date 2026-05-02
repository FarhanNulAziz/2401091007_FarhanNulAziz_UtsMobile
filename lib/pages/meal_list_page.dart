import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../service/api_service.dart';
import 'detail_page.dart';

class MealsPage extends StatelessWidget {
  final String category;
  MealsPage({required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: FutureBuilder<List<Meal>>(
        future: ApiService.fetchMeals(category),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final meals = snapshot.data!;

          return ListView.builder(
            itemCount: meals.length,
            itemBuilder: (context, i) {
              final meal = meals[i];

              return ListTile(
                leading: Image.network(meal.thumbnail),
                title: Text(meal.name),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(id: meal.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}