import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoryPage extends StatefulWidget {
  final List<String> historyList;

  const HistoryPage({super.key, required this.historyList});

  @override
  // ignore: library_private_types_in_public_api
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late List<String> historyList;

  @override
  void initState() {
    super.initState();
    historyList = widget.historyList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(right: 40.0),
          child: Center(
            child: Text(
              'History',
              style: GoogleFonts.pacifico(
                fontSize: 27,
                color: Colors.white,
              ),
            ),
          ),
        ),
        backgroundColor: Colors.purple[200],
      ),
      body: ListView.builder(
        itemCount: historyList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(left: 25.0, right: 25, top: 30),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      historyList[index],
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => removeTaskFromHistory(index),
                    icon: const Icon(Icons.delete),
                    color: Colors.red,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void removeTaskFromHistory(int index) {
    setState(() {
      historyList.removeAt(index);
    });
  }
}
