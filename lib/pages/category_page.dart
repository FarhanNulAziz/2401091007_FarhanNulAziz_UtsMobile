import 'package:flutter/material.dart';
import '../models/category.dart';
import '../service/api_service.dart';
import 'search_page.dart';
import 'meal_list_page.dart';

class CategoryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kategori"),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SearchPage(),
                ),
              );
            },
          )
        ],
      ),
      body: FutureBuilder<List<Category>>(
        future: ApiService.fetchCategories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error"));
          }

          final data = snapshot.data!;

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemCount: data.length,
            itemBuilder: (context, i) {
              final item = data[i];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealsPage(category: item.name),
                    ),
                  );
                },
                child: Card(
                  child: Column(
                    children: [
                      Image.network(item.thumbnail),
                      Text(item.name),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}