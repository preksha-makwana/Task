import 'package:flutter/material.dart';

class dashBoardScreen extends StatefulWidget {
  const dashBoardScreen({super.key});

  @override
  State<dashBoardScreen> createState() => _dashBoardScreenState();
}

class _dashBoardScreenState extends State<dashBoardScreen> {
  final List<Map<String, dynamic>> stats = [
    {
      "title": "Sales",
      "value": "1,250",
      "image": "Assets/sales.png",
      "color": Colors.blue
    },
    {
      "title": "Orders",
      "value": "320",
      "image": "Assets/orders.png",
      "color": Colors.blue
    },
    {
      "title": "Revenue",
      "value": "\$12,400",
      "image": "Assets/revenue.png",
      "color": Colors.blue
    },
    {
      "title": "Lost Deals",
      "value": "15",
      "image": "Assets/lost_deal.png",
      "color": Colors.blue
    },
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount;
    if (screenWidth >= 1200) {
      crossAxisCount = 4; // Desktop
    } else if (screenWidth >= 900) {
      crossAxisCount = 3; // Tablet landscape
    } else if (screenWidth >= 600) {
      crossAxisCount = 2; // Tablet portrait / large mobile
    } else {
      crossAxisCount = 1; // Mobile
    }

    double iconSize = screenWidth / (crossAxisCount * 6);
    if (iconSize > 60) iconSize = 60;
    if (iconSize < 40) iconSize = 40;

    double valueFontSize = screenWidth / (crossAxisCount * 10);
    if (valueFontSize > 24) valueFontSize = 24;
    if (valueFontSize < 18) valueFontSize = 18;

    double titleFontSize = screenWidth / (crossAxisCount * 20);
    if (titleFontSize > 18) titleFontSize = 18;
    if (titleFontSize < 14) titleFontSize = 14;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.white),
          onPressed: () {
            print("Notification button clicked...");
          },
        ),
        title: const Text(
          "Analytics Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.blue.shade700,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            width: 40,
            height: 40,
            child: Image.asset(
              "Assets/logo.png",
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: stats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            final item = stats[index];
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                // Log
                print('Card clicked: ${item["title"]}');
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        item["image"],
                        height: iconSize,
                        width: iconSize,
                        color: item["color"],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item["value"],
                        style: TextStyle(
                          fontSize: valueFontSize,
                          fontWeight: FontWeight.bold,
                          color: item["color"],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item["title"],
                        style: TextStyle(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
