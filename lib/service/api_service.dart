import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:self_learn19/model/product.dart';



class ApiService{
      // store data
      static const String baseUrl = "http://10.0.2.2:3000/products";

        // GET DATA
      Future<List<Product>> getProducts()async{
            final respone = await http.get(Uri.parse(baseUrl));


      // checking status code
          if(respone.statusCode == 200) {
              
              List jsonData = jsonDecode(respone.body);

              return jsonData.map((e)=> Product.fromJson(e)).toList();
          }

          throw Exception("Load the rror ");

      }


    // Add Products
      Future<void> addProducts(Product product)async{
            await http.post(
              Uri.parse(baseUrl),
            
                headers: {
                  "Content-Type" : "application/json",

                }, 

                body: jsonEncode(product.toJson()),
            );


      }


      // Update Products
        Future<void> updateProduct(Product product)async{
              await http.put(Uri.parse("$baseUrl/${product.id}"), 
              headers: {
                "Content-Type" : "application/json",
              }, body: jsonEncode(product.toJson()),
              );

        }


        // Delete Products
          Future<void> deleteProducts(Product product)async{
                await http.delete(Uri.parse("$baseUrl/${product.id}"));
          }
}


