import 'package:flutter/material.dart';
import 'package:todolist/util/mybutton.dart';

// ignore: must_be_immutable
class DialogBox extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  final controller;
  // voidcallback is a callback function that does not take any parameters or return a value
  VoidCallback onsave;
  VoidCallback oncancel;

  DialogBox({
    super.key,
    required this.controller,
    required this.onsave,
    required this.oncancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      content: SizedBox(
        width: 300,
        height: 200,
        child: Column(
          children: [
            // get user input
            Padding(
              padding: const EdgeInsets.only(top: 50.0),
              child: TextField(
                style: const TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
                controller: controller,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Add a new task",
                    hintStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
              ),
            ),

            const SizedBox(height: 30),

            // Make button save and cancel
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // save button
                Mybutton(text: "Save", onPressed: onsave),
                // cancel button
                Mybutton(text: "Cancel", onPressed: oncancel),
              ],
            )
          ],
        ),
      ),
    );
  }
}
