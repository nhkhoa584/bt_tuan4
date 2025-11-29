import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Grid Views")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // SECTION 1 --------------------------------------------------
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                "Fixed Column Grid",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: List.generate(
                12,
                    (i) => Column(
                  children: [
                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(Icons.star, size: 40),
                    ),
                    Text("Item ${i + 1}")
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // SECTION 2 --------------------------------------------------
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                "Responsive Grid",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
            ),

            GridView.extent(
              maxCrossAxisExtent: 150,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.8,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: List.generate(
                12,
                    (i) => Column(
                  children: [
                    Container(
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(Icons.image, size: 50),
                    ),
                    Text("Item ${i + 1}")
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
