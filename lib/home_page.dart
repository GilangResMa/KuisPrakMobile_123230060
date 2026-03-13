import 'package:flutter/material.dart';
import 'package:kuis123230060/login_page.dart';
import 'package:kuis123230060/about_page.dart';
import 'package:kuis123230060/order_page.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Widget _buildMenuCard(String name, int price, String imagePath) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Column(
        children: [
          Image.asset(
            imagePath,
            width: double.infinity,
            height: 150,
            fit: BoxFit.cover,
          ),

          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Text(
                  name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),

                Text(
                  'Rp $price',
                  style: TextStyle(fontSize: 13, color: Colors.black),
                ),
                SizedBox(height: 4),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderPage(
                            name: name,
                            price: price,
                            imagePath: imagePath,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Pesan'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(
          'Home Page',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Center(
              child: Text(
                'Selamat datang @${widget.username}!',
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 5),
        
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AboutPage()),
                  );
                },
                child: Text(
                  'Klik untuk ke halaman About',
                  style: TextStyle(color: Colors.green),
                ),
              ),
            ),
            SizedBox(height: 20),
        
            Center(
              child: Text(
                'Daftar Menu:',
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
        
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: GridView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                  childAspectRatio: 0.78,
                ),
                  children: [
                    _buildMenuCard('Nasi Goreng', 15000,'assets/piring.jfif',),
                    _buildMenuCard('Mie Ayam', 12000, 'assets/piring.jfif'),
                    _buildMenuCard('Sate Ayam', 20000,'assets/piring.jfif',),
                    _buildMenuCard('Bakso', 10000, 'assets/piring.jfif'),
                    _buildMenuCard('Soto Ayam', 13000, 'assets/piring.jfif',),
                    _buildMenuCard('Gado-gado', 14000, 'assets/piring.jfif'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
