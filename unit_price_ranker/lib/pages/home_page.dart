import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Column(
        children: [
          const Text(
            'Select a Unit to Compare by:',
            style: TextStyle(fontSize: 18),
          ),
          DropdownMenu(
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
    );
  }
}
