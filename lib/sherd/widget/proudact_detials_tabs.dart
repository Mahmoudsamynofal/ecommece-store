import "package:flutter/material.dart";

class ProudactDetialsTabs extends StatelessWidget {
  const ProudactDetialsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            labelColor: const Color.fromARGB(255, 146, 57, 57),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "Details"),
              Tab(text: "Pruduct Reviews"),
            ],
          ),
          Container(
            height: 300, // Set a fixed height for the TabBarView
            child: TabBarView(
              children: [
                
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "This is the reviews tab. Here you can read customer reviews about the product.",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "This is the specifications tab. Here you can find technical specifications of the product.",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}