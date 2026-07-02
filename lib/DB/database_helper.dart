// Import module
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';


class DatabaseHelper{
      static Database? _database;

      // get database
          Future<Database> get database async{
                _database ??= await initDatabase();

              return _database!;
          }

      // initDatabase
          Future<Database> initDatabase()async{
                // store variable
                String path = join(
                  await getDatabasesPath(), 'shop.db',
                );

                    return openDatabase(path, version: 1, onCreate: (db, version) async{

                        await db.execute(
                          '''   
                                  CREATE TABLE products( 
                                        id INTEGER PRIMARY AUTOINCREMENT,
                                        name TEXT,
                                        price REAL,
                                        quantity INTEGER
                                  )


                          '''
                        );
                    },);

                    
          }      
}