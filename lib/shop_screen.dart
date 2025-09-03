
import 'package:flutter/material.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Shop',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search eye care products...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () {
                    // TODO: Implement filter functionality
                  },
                ),
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart_outlined),
                      onPressed: () {
                        // TODO: Implement cart functionality
                      },
                    ),
                    Positioned(
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 12,
                          minHeight: 12,
                        ),
                        child: const Text(
                          '2', // Placeholder for item count
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCategoryButton('All', true),
                _buildCategoryButton('Glasses', false),
                _buildCategoryButton('Drops', false),
                _buildCategoryButton('Supplements', false),
              ],
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              padding: const EdgeInsets.all(16.0),
              children: const [
                ProductCard(
                  image: 'assets/glasses1.png', // You'll need to add these assets
                  name: 'Classic Reading Glasses',
                  price: '\$489',
                ),
                ProductCard(
                  image: 'assets/eyedrops1.png',
                  name: 'Refreshing Eye Drops',
                  price: '\$559',
                ),
                ProductCard(
                  image: 'assets/contactlens1.png',
                  name: 'Stylish Blue',
                  price: '\$189',
                ),
                ProductCard(
                  image: 'assets/glasses2.png',
                  name: 'Stylish Bight Glasses',
                  price: '\$189',
                ),
                ProductCard(
                  image: 'assets/contactlenssolution1.png',
                  name: 'Contact Lens Solution',
                  price: '\$249',
                ),
                ProductCard(
                  image: 'assets/contactlenssolution2.png',
                  name: 'Contact Lens Solution',
                  price: '\$379',
                ),
                ProductCard(
                  image: 'assets/supplement1.png',
                  name: 'Coceming',
                  price: '\$199',
                ),
                ProductCard(
                  image: 'assets/supplement2.png',
                  name: 'Vision Eye Vitamins',
                  price: '\$309',
                ),
                ProductCard(
                  image: 'assets/eyemask1.png',
                  name: 'Soothing Eye Masks',
                  price: '\$199',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryButton(String text, bool isSelected) {
    return ElevatedButton(
      onPressed: () {
        // TODO: Implement category filter
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? const Color(0xFF007BFF) : Colors.grey.shade200,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 0,
      ),
      child: Text(
        text,
        style: TextStyle(color: isSelected ? Colors.white : Colors.black87),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final String price;

  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(price),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < 4 ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 15,
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


