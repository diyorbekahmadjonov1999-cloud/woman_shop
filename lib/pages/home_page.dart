import 'package:flutter/material.dart';

import '../details/category_card.dart';
import '../details/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Product List"),
        leading: Icon(Icons.menu),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 5),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.filter_alt_outlined),
            ),
          ),
        ],
      ),

      body: Padding(
        padding:  EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
          
              Card(
                elevation: 3,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search Your Product",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                ),
              ),
          
              SizedBox(height: 20),
          
              Padding(
                padding:  EdgeInsets.only(right: 13,left: 13),
                child: Row(
                  children: [
                    Text(
                      "Category",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "See All",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryCard(
                    icon: Icons.checkroom_outlined,
                    title: "Apparel",
                    isSelected: true,
                  ),
          
                  CategoryCard(
                    icon: Icons.snowshoeing,
                    title: "Shoe",
                  ),
          
                  CategoryCard(
                    icon: Icons.face,
                    title: "Beauty",
                  ),
          
                  CategoryCard(
                    icon: Icons.electric_bolt,
                    title: "Electric",
                  ),
                ],
              ),
              SizedBox(height: 20),

              Padding(
                padding:  EdgeInsets.only(bottom:  5),
                child: Column(
                  children: [
                    ProductCard(
                      image: 'https://i.pinimg.com/736x/89/ac/78/89ac7841d71b268c291db5110f1075a7.jpg',
                      name: 'Cotton Shirt',
                      description: 'This is 100% cotton shirt which is made by Bangladesh',
                      oldPrice: '\$150',
                      price: '\$112',
                    ),
                    SizedBox(height: 7),

                    ProductCard(
                      image: 'https://i.pinimg.com/736x/49/09/f8/4909f889b475b6a3913fc7086908a693.jpg',
                      name: 'Ladies Watch',
                      description: 'This is 100% cotton shirt which is made by Bangladesh',
                      oldPrice: '\$150',
                      price: '\$112',
                    ),
                    SizedBox(height: 7),

                    ProductCard(
                      image: 'https://i.pinimg.com/736x/3e/64/74/3e647439fc019aa33d19b83324c5c8cb.jpg',
                      name: 'Ladies Watch',
                      description: 'This is 100% cotton shirt which is made by Bangladesh',
                      oldPrice: '\$150',
                      price: '\$112',
                    ),
                    SizedBox(height: 7),

                    ProductCard(
                      image: 'https://i.pinimg.com/736x/cf/b5/3c/cfb53c385f7e19a34763d12d6fdd949f.jpg',
                      name: 'Ladies Watch',
                      description: 'This is 100% cotton shirt which is made by Bangladesh',
                      oldPrice: '\$150',
                      price: '\$112',
                    ),
                    SizedBox(height: 7),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
