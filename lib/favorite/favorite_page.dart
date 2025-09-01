import 'package:dating_app/core/app_color.dart';
import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Favorites"), centerTitle: true),
      body: GridView.builder(
        itemCount: 10,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          mainAxisSpacing: 20,
          crossAxisSpacing: 10,
        ),
        itemBuilder: (context, state) => ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(10),
          child: Column(
            children: [
              Expanded(
                child: Image.network(
                  width: double.infinity,
                  "https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 5),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Jenny, 23", style: TextStyle(fontSize: 16)),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_sharp,
                            size: 13,
                            color: AppColor.cardText,
                          ),
                          Text(
                            "Indonesia",
                            style: TextStyle(color: AppColor.cardText),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 20,
                            width: 70,
                            padding: EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: AppColor.secondaryColor,
                            ),
                            child: Icon(
                              Icons.favorite_rounded,
                              size: 15,
                              color: Colors.white,
                            ),
                          ),
                          Container(
                            height: 20,
                            width: 50,
                            decoration: BoxDecoration(color: Colors.white),
                            child: Center(child: Text("👋")),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
