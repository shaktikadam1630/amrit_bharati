import 'package:flutter/material.dart';

class ProductSection extends StatelessWidget {
  final String title;

  const ProductSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 20),

        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Container(
                width: 150,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFFF26522)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [
                    SizedBox(height: 10),
                    Icon(Icons.shopping_bag, size: 60),
                    SizedBox(height: 10),
                    Text("Product Name"),
                    SizedBox(height: 6),
                    Text("₹299"),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
