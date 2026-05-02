import 'package:flutter/material.dart';

import 'package:uts_mobile/models/model_masakan.dart';
import 'package:uts_mobile/pages/page_detail_masakan.dart';
import 'package:uts_mobile/service/api_service.dart';

class PageMasakanJson extends StatefulWidget {
  const PageMasakanJson({super.key});

  @override
  State<PageMasakanJson> createState() => _PageMasakanJsonState();
}

class _PageMasakanJsonState extends State<PageMasakanJson> {
  late Future<List<ModelMasakan>> futureMasakan;

  List<ModelMasakan> allMasakan = [];
  List<ModelMasakan> filteredMasakan = [];

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureMasakan = ApiService.fetchDataMasakan().then((data) {
      allMasakan = data;
      filteredMasakan = data;
      return data;
    });
  }

  void searchMasakan(String query) {
    final results = allMasakan.where((masakan) {
      return masakan.categories.contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredMasakan = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Masakan Json"),
        backgroundColor: Colors.lightBlue,
      ),
      body: FutureBuilder<List<ModelMasakan>>(
        future: futureMasakan,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Terjadi Kesalahan"));
          }

          return Column(
            children: [
              // 🔍 SEARCH
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextField(
                  controller: searchController,
                  onChanged: searchMasakan,
                  decoration: InputDecoration(
                    hintText: "Search Masakan..",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.all(12),
                  itemCount: filteredMasakan.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 3 / 4,
                  ),
                  itemBuilder: (context, index) {
                    final masakan = filteredMasakan[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PageDetailMasakan(masakan: masakan),
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(10),
                                ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}