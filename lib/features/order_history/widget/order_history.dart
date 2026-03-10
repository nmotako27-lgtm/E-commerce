import 'package:ecommerce_app/core/functions/get_order_list.dart';
import 'package:flutter/material.dart';

class OrderHistory extends StatelessWidget {
  const OrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Orders", style: TextStyle(fontWeight: FontWeight.w500)),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
          ),
          bottom: TabBar(
            dividerColor: Colors.transparent,
            indicatorColor: const Color.fromARGB(255, 115, 96, 237),
            indicatorPadding: EdgeInsetsGeometry.only(top: 10),
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: TextStyle(color: const Color.fromARGB(255, 16, 16, 16)),
            unselectedLabelStyle: TextStyle(),

            splashFactory: InkRipple.splashFactory,
            padding: EdgeInsets.symmetric(vertical: 15),
            tabs: [
              Text(
                "Active",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                "Completed",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                "Cancel",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            GetOrderList(status: "active"),
            GetOrderList(status: "completed"),
            GetOrderList(status: "cancel"),
          ],
        ),
      ),
    );
  }
}
