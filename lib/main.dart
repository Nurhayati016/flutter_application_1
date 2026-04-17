import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ===================== ROOT APP =====================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toko Online',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.grey,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

// ===================== MODEL =====================
class Product {
  final String name;
  final int price;
  final String image;

  Product({required this.name, required this.price, required this.image});
}

// ===================== HOME PAGE =====================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  List<Product> cart = [];

  // HANYA 1 PRODUK + GAMBAR JELAS
  final List<Product> products = [
    Product(
      name: 'Sepatu Sport',
      price: 350000,
      image:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${product.name} ditambahkan')));
  }

  void removeFromCart(int index) {
    setState(() {
      cart.removeAt(index);
    });
  }

  int get totalPrice => cart.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      buildSearch(),
      buildCart(),
      buildFavorite(),
      buildProfile(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Toko Online'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 88, 162, 211),
        foregroundColor: Colors.black,
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.blue),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, color: Colors.green),
            label: 'Cari',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, color: Colors.orange),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite, color: Colors.red),
            label: 'Favorit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.purple),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  // ===================== BERANDA =====================
  Widget buildHome() {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        childAspectRatio: 1,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          elevation: 2,
          child: Column(
            children: [
              Expanded(
                child: Image.network(
                  product.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(product.name, style: const TextStyle(fontSize: 18)),
              ),
              Text('Rp ${product.price}'),
              TextButton(
                onPressed: () => addToCart(product),
                child: const Text('Tambah ke Keranjang'),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===================== CARI =====================
  Widget buildSearch() {
    return const Center(child: Text('Halaman Cari'));
  }

  // ===================== KERANJANG =====================
  Widget buildCart() {
    return Column(
      children: [
        Expanded(
          child: cart.isEmpty
              ? const Center(child: Text('Keranjang kosong'))
              : ListView.builder(
                  itemCount: cart.length,
                  itemBuilder: (context, index) {
                    final item = cart[index];
                    return ListTile(
                      title: Text(item.name),
                      subtitle: Text('Rp ${item.price}'),
                      trailing: TextButton(
                        onPressed: () => removeFromCart(index),
                        child: const Text('Hapus'),
                      ),
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text('Total: Rp $totalPrice'),
              TextButton(
                onPressed: cart.isEmpty
                    ? null
                    : () {
                        setState(() => cart.clear());
                      },
                child: const Text('Checkout'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ===================== FAVORIT =====================
  Widget buildFavorite() {
    return const Center(child: Text('Halaman Favorit'));
  }

  // ===================== PROFIL =====================
  Widget buildProfile() {
    String nama = "Nurhayati";
    String bio =
        "Saya Seorang Mahasiswa. Saya suka belanja online dan jalan-jalan.";

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color.fromARGB(255, 223, 58, 154),
              child: Text('N'),
            ),
            const SizedBox(height: 10),
            Text(
              nama,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(bio, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
