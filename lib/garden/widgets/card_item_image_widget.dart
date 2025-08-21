import 'package:flutter/material.dart';

import '../../on_boarding/full_connection.dart';

class CardItemImageWidget extends StatelessWidget {
  CardItemImageWidget({
    super.key,
    required this.image,
    required this.title,
    required this.number,
    required this.subtitle,
  });
  String image;
  String title;
  String number;
  String subtitle;
  Map<String, String> saveData = {
    "moisture": "46", // initial default
    "temperature": "27", // initial default
  };
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xffF9F9F9),
      ),

      width: double.infinity,
      height: 170,
      child: Column(
        children: [
          Image.asset(image),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
              children: [
                Text(title, style: TextStyle(fontSize: 14)),
                Spacer(),
                Column(
                  children: [
                    StreamBuilder<String>(
                      stream: BluetoothConnectionScreenState.onDataReceived,
                      initialData: "42",
                      builder: (context, snapshot) {
                        final data = snapshot.data ?? "42";

                        if (data.startsWith("moisture:")) {
                          saveData["moisture"] = data.substring(
                            9,
                            11,
                          ); // آخر قيمة moisture
                        } else if (data.startsWith("temperature:")) {
                          saveData["temperature"] = data.substring(
                            12,
                            14,
                          ); // آخر قيمة temperature
                        }

                        return number == "1"
                            ? Text(
                              "${saveData["moisture"]}%",
                              style: const TextStyle(fontSize: 16),
                            )
                            : Text(
                              "${saveData["temperature"]}°C",
                              style: const TextStyle(fontSize: 16),
                            );
                      },
                    ),
                    Text(subtitle, style: TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
