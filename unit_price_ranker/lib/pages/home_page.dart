import 'package:flutter/material.dart';
import 'package:unit_price_ranker/pages/rank_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //final _unitCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Select a unit category:',
              style: TextStyle(fontSize: 18),
            ),
            // Reference (https://api.flutter.dev/flutter/material/DropdownMenu-class.html): Creating a drop-down menu with entries for each unit category
            DropdownMenu(
              enableFilter: false,
              enableSearch: false,
              onSelected: (unit) {
                if (unit != null) {
                  setState(() {
                    // Set Unit Category here (provider)
                    //_unitCategory = unit;
                  });
                }
              },
              dropdownMenuEntries: <DropdownMenuEntry<String>>[
                DropdownMenuEntry(value: "weight", label: "Weight"),
                DropdownMenuEntry(value: "volume", label: "Volume"),
                DropdownMenuEntry(value: "length", label: "Length"),
                DropdownMenuEntry(value: "area", label: "Area"),
                DropdownMenuEntry(value: "count", label: "Count"),
              ],
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => const RankPage())),
              child: const Text('Start Comparing'),
            ),
          ],
        ),
      ),
    );
  }
}
