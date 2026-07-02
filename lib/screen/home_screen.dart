import 'package:flutter/material.dart';
import 'package:self_learn19/model/product.dart';
import 'package:self_learn19/service/api_service.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // call api service
  final api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "CRUD REST API Connect MySQL",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: FutureBuilder(
        future: api.getProducts(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              // final
              final product = products[index];

              return ListTile(
                title: Text(product.name),
                subtitle: Text(product.price.toString()),
                trailing: Text(product.quantity.toString()),
              );
            },
          );
        },
      ),
    );
  }
}
