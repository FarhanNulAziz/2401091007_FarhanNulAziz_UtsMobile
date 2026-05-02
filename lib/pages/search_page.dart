import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../service/api_service.dart';
import 'detail_page.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<Meal> results = [];
  bool loading = false;
  TextEditingController controller = TextEditingController();

  void search() async {
    String keyword = controller.text.trim();

    if (keyword.isEmpty) return;

    setState(() => loading = true);

    try {
      final data = await ApiService.searchMeals(keyword);
      setState(() => results = data);
    } catch (e) {
      results = [];
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Cari masakan ",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: search,
                  child: Text("Cari"),
                )
              ],
            ),
          ),

          if (loading) CircularProgressIndicator(),

          Expanded(
            child: results.isEmpty
                ? Center(child: Text("Maaf, masakan tidak ditemukan"))
                : ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, i) {
                final meal = results[i];

                return ListTile(
                  title: Text(meal.name),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DetailPage(id: meal.id),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}