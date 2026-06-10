import 'package:flutter/material.dart';
import 'package:nyunyu/components/product_card_component.dart';
import 'package:nyunyu/providers/favorite_provider.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final favorites = favoriteProvider.favorites;

    return Scaffold(
      appBar: AppBar(
        title: Text("Favorite (${favoriteProvider.favoriteCount})"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Text("Belum ada product yang difavoritkan"),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                int columnCount = 2;
                if (constraints.maxWidth >= 900) {
                  columnCount = 4;
                } else if (constraints.maxWidth >= 600) {
                  columnCount = 3;
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columnCount,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    return ProductCardComponent(product: favorites[index]);
                  },
                );
              },
            ),
    );
  }
}
