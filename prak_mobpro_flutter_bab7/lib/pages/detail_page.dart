import 'package:flutter/material.dart';
import '../models/film.dart';

class DetailPage extends StatelessWidget {
  final Film film;

  const DetailPage({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(film.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(film.image),
            const SizedBox(height: 16),
            Text(
              film.title,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Director: ${film.director}'),
            Text('Release Year: ${film.releaseDate}'),
            const SizedBox(height: 16),
            Text(film.description),
          ],
        ),
      ),
    );
  }
}
