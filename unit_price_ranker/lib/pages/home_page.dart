import 'package:flutter/material.dart';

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
                DropdownMenuEntry(value: "count", label: "Count"),
                DropdownMenuEntry(value: "weight", label: "Weight"),
                DropdownMenuEntry(value: "volume", label: "Volume"),
                DropdownMenuEntry(value: "length", label: "Length/Distance"),
                DropdownMenuEntry(value: "area", label: "Area"),
                DropdownMenuEntry(value: "time", label: "Time"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
