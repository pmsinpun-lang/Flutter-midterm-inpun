import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'INPUN Midterm',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

// --------------------------- Drawer ---------------------------
class MyDrawer extends StatelessWidget {
  final int cartCount;

  const MyDrawer({super.key, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Center(
              child: Text(
                'INPUN Midterm Menu',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text('Product'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => ProductPage(cartItems: const [])),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: Text('Cart ($cartCount)'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => CartPage(cartItems: const [])),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Developer'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DeveloperPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// --------------------------- Home ---------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static String? get routeName => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      drawer: const MyDrawer(cartCount: 0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.home, size: 90, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              'ຍິນດີຕ້ອນຮັບສູ່ໜ້າ Home 🏠',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------- Product ---------------------------
class ProductPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  const ProductPage({super.key, required this.cartItems});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final List<Map<String, dynamic>> products = [
    {
      'name': 'iPhone 16',
      'price': '35,000,000 ກີບ',
      'img':
          'https://th.bing.com/th?q=iPhone+16+Png+Icon&w=120&h=120&c=1&rs=1&qlt=70&o=7&cb=1&pid=InlineBlock&rm=3&mkt=en-WW&cc=LA&setlang=en&adlt=moderate&t=1&mw=247'
    },
    {
      'name': 'MacBook Air',
      'price': '20,000,000 ກີບ',
      'img':
          'https://th.bing.com/th/id/OIP.p4w9ZKjv1JTjEDNiCW1VfgHaEK?w=285&h=180&c=7&r=0&o=7&cb=12&pid=1.7&rm=3'
    },
    {
      'name': 'AirPods Pro',
      'price': '3,500,000 ກີບ',
      'img':
          'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/MQD83_AV1?wid=572&hei=572&fmt=jpeg&qlt=95&.v=1660803972361'
    },
    {
      'name': 'samsung s25 ultra',
      'price': '25,500,000 ກີບ',
      'img':
          'https://th.bing.com/th/id/OIP.J5HF0GeZI8vLxsYlmgM-9gHaEa?w=286&h=180&c=7&r=0&o=7&cb=12&pid=1.7&rm=3'
    },
    {
      'name': 'vivo x200 pro',
      'price': '35,500,000 ກີບ',
      'img':
          'https://th.bing.com/th/id/OIP.3-lvau5zycZzs_Q9jYDJ1wHaHa?w=186&h=186&c=7&r=0&o=7&cb=12&pid=1.7&rm=3'
    },
    
  ];

  late List<Map<String, dynamic>> cart;

  @override
  void initState() {
    super.initState();
    cart = List.from(widget.cartItems);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => CartPage(cartItems: cart)),
              );
            },
          )
        ],
      ),
      drawer: MyDrawer(cartCount: cart.length),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return Card(
            margin: const EdgeInsets.all(8),
            elevation: 3,
            child: ListTile(
              leading: Image.network(p['img']!, width: 60),
              title: Text(p['name']!),
              subtitle: Text("ລາຄາ: ${p['price']}"),
              trailing: ElevatedButton(
                onPressed: () {
                  setState(() {
                    cart.add(p);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${p['name']} ເພີ່ມໃສ່ລົດເຂັນແລ້ວ ✅")),
                  );
                },
                child: const Text('ເພີ່ມ'),
              ),
            ),
          );
        },
      ),
    );
  }
}

// --------------------------- Cart ---------------------------
class CartPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  const CartPage({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      drawer: MyDrawer(cartCount: cartItems.length),
      body: cartItems.isEmpty
          ? const Center(
              child: Text('ບໍ່ມີສິນຄ້າໃນລົດເຂັນ'),
            )
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 3,
                  child: ListTile(
                    leading: Image.network(item['img']!, width: 60),
                    title: Text(item['name']!),
                    subtitle: Text(item['price']!),
                  ),
                );
              },
            ),
    );
  }
}

// --------------------------- Developer ---------------------------
class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Developer')),
      drawer: const MyDrawer(cartCount: 0),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  'https://scontent-bkk1-2.xx.fbcdn.net/v/t39.30808-1/553128684_1345063780670376_7329802259302411631_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=104&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeGcuH8T5-Ky6iVEPXLvhcrMfJ5bQlEkcVB8nltCUSRxUPwd_9_4g_y4JvUxfRnKOK935LYKSfP04L6R9Pup6mDt&_nc_ohc=3q-6G04B4REQ7kNvwHhr5SC&_nc_oc=AdlwAIoEZeTZHEuu3lVhLmzNQ5isOkkPUFRkEud06HVJ3irROVu1k7TfXerv3LOVajo&_nc_zt=24&_nc_ht=scontent-bkk1-2.xx&_nc_gid=1zax9g-fxhQWKIDXoUxdvQ&oh=00_Afdl2g5H1KVBGPriqHMblwLnOcB_xSxaNHEf126zMz6RvA&oe=68FCFB99',
                ),
              ),
              SizedBox(height: 20),
              Text(
                'ຊື່: ອິນປັນ ພິມມະສອນ',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                'ນັກສຶກສາສາຂາ IT',
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}