import 'package:self_learn19/DB/database_helper.dart';

class Product{
    // store data
      final int? id;
      final String name;
      final double price;
      final int quantity;


          Product({
            this.id,
            required this.name,
            required this.price,
            required this.quantity
          });


          factory Product.fromJson(Map<String,dynamic> json){
                return Product(
                  id: json['id'],
                  name: json['name'],
                   price: json['price'],
                    quantity: json['quantity']
                    );
          }

          Map<String,dynamic> toJson(){
              return {
                  "id" : id,
                  "name" : name,
                  "price" : price,
                  "quantity" : quantity,

              };
          }

          // Insert Products Part 1
        Future<int> insertProducts(Product product)async{
              final db = await DatabaseHelper().database;

            return db.insert("products", product.toJson());
        }


          // Insert Products Part 2

            Future<int> insertProduct(Product product)async{
                return await insertProduct(
                    Product(
                      name: "MacBook Pro2025", 
                      price: 600,
                       quantity: 20
                       ),
                );
            }

            // READ Products

        Future<List<Product>> readProduct(Product product)async{
              final db = await DatabaseHelper().database;

              // list of map
              final List<Map<String,dynamic>> maps = await db.query("products");   // name of table

            return maps.map((e) => Product.fromJson(e)).toList();
        }




        // Update Products
          Future<int> updateProducts(Product product)async{
                final db = await DatabaseHelper().database;

                    return await db.update("products", product.toJson(), where: 'id=?', whereArgs: [product.id]);
          }

            // Delete Products
          Future<int> deleteProduct(Product product)async{
                final db =await DatabaseHelper().database;

                return await db.delete(
                  'products',
                  where: 'id=?', 
                 whereArgs: [id]
                );
          }
}