import 'package:flutter/material.dart';
import 'package:bases_app_api/data/models/categorie.dart';
import 'package:bases_app_api/data/service/categorie_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Categorie>? lesCategories;
  bool isLoaded = false;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    final categorieService = CategorieService();
    lesCategories = await categorieService.getAllCategories();
    setState(() {
      isLoaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: isLoaded && lesCategories != null
          ? SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: lesCategories!
                              .map(
                                (categorie) => Column(
                                  children: [
                                    const SizedBox(height: 4),
                                    Row(children: [
                                      Expanded(child: Text(categorie.libelle, style: const TextStyle(fontSize: 24))),
                                      Expanded(
                                        child:Image.network("http://10.0.2.2/maya-api/public${categorie.imageUrl}")
                                      ),
                                    ]),
                                    const SizedBox(height: 4),
                                    const Divider(),
                                  ],
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}

