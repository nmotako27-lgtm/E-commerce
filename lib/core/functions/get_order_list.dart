import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/core/models/order_model.dart';
import 'package:ecommerce_app/core/services/order_service.dart';

class GetOrderList extends StatelessWidget {
  final String status;
  final OrderService orderService = OrderService();

  GetOrderList({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: orderService.getOrdersByStatus(status),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return const Center(child: CircularProgressIndicator());

        var orders = snapshot.data!;

        return ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, index) {
            var order = orders[index];

            return Card(
              elevation: 3,
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 125,
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.red,
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: Image.network(
                        order.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.network(
                            "https://images.unsplash.com/photo-1542291026-7eec264c27ff",
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.productName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            order.brand,
                            style: TextStyle(
                              color: Color.fromARGB(183, 62, 62, 62),
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "\$${order.price}",
                            style: TextStyle(
                              color: Color.fromARGB(255, 115, 96, 237),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color.fromARGB(
                                  255,
                                  115,
                                  96,
                                  237,
                                ),
                                foregroundColor: Colors.white,
                              ),
                              child: Text("Track Order"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
