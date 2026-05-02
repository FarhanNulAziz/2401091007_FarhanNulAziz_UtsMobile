import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../service/api_service.dart';

class DetailPage extends StatelessWidget {
  final String id;
  DetailPage({required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder<Meal>(
        future: ApiService.fetchDetail(id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final meal = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(meal.thumbnail),
                Text(meal.name),
                Text("Kategori: ${meal.category}"),
                Text("Asal: ${meal.area}"),

                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(meal.instructions ?? ""),
                ),

                ...meal.ingredients!.map((e) => Text(e)).toList(),
              ],
            ),
          );
        },
      ),
    );
  }
}