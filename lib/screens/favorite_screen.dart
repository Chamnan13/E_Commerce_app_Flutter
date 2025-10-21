import 'package:e_commerce_app/widgets/favorite.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final favorites = FavoriteCartManager().favorites;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            "Favorite",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body:
          favorites.isEmpty
              ? Center(child: Text("No favorites yet"))
              : ListView.builder(
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final phone = favorites[index];
                  return Padding(
                    padding: const EdgeInsets.only(
                      left: 25,
                      right: 25,
                      bottom: 5,
                    ),
                    child: Card.outlined(
                      color: Colors.white,
                      child: ListTile(
                        leading: Image.asset(phone.image, width: 60),
                        title: Text(
                          phone.name,
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          "Price  \$${phone.price}",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              FavoriteCartManager().removeFromFavorites(phone);
                            });
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
    );
  }
}
