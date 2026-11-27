import 'package:flutter/material.dart';
import 'package:p7mobile/cart_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => CartModel(),
    child: MyApp(),
    ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Paedi',
      debugShowCheckedModeBanner: false,
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  final List<Product> products = [
    Product('Laptop'),
    Product('PS 5'),
    Product('Kursi Pijat'),
    Product('AC'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tokopaedi'),
        backgroundColor: Colors.amber,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
              return Badge(
                label: Text('${cart.totalItems}'),
                isLabelVisible: cart.totalItems > 0,
                child: IconButton(
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CartPage(),
                      ));
                  },
                  icon: Icon(Icons.shopping_cart)),
              );
              },
            ),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index){
          final product = products[index];
          return ListTile(
            title: Text(product.nama),
            trailing: IconButton(
              onPressed: (){
                Provider.of<CartModel>(context, listen: false).add(product);
              }, 
              icon: Icon(Icons.shopping_cart_checkout))
          );
        },
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       title: Text('Keranjang'),
        backgroundColor: Colors.green,
        centerTitle: true,
     ),
     body: Consumer<CartModel>(
      builder: (context, cart, child){
        if(cart.totalItems == 0){
          return const Center(
            child: Text('Keranjang masih kosong'),
          );
        }
        return ListView.builder(
          itemCount: cart.totalItems,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(cart.items[index].nama),
              trailing: TextButton.icon(
                onPressed: () => cart.removeAt(index),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus'),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red,
                ),
              ),
            );
          },
        );
      },
     ),
    );
  }
}
