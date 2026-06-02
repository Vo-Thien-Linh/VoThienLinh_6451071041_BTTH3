import 'package:flutter/material.dart';

class AboutMeWidget extends StatelessWidget {
  final TextEditingController controller;

  const AboutMeWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "About me",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: controller,
            maxLines: 10,
            decoration: InputDecoration(
              hintText: "Tell me about you.",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("SAVE"),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("CLOSE"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}