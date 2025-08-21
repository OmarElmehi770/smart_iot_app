import 'package:flutter/material.dart';
import '../on_boarding/full_connection.dart'; // فيه StreamController

class CarsCard extends StatelessWidget {
   CarsCard({super.key});

  final Map<String, String> saveData = {
    "carNumbers": "3",
  };
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
            child: Image.asset('assets/images/car_garage.jpg'),
          ),
          const SizedBox(height: 15),

          // هنا نستخدم StreamBuilder
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Text(
                  'Total Cars',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),

                // StreamBuilder عشان يسمع أي داتا جاية من البلوتوث
                StreamBuilder<String>(
                  stream: BluetoothConnectionScreenState.onDataReceived,
                  initialData: "0", // القيمة الافتراضية قبل ما ييجي أي داتا
                  builder: (context, snapshot) {
                    final data = snapshot.data ?? "0";

                    if (data.startsWith("carsNumber:")){
                      saveData["carNumbers"] = data.substring(11,12);
                    }
                    return Text(
                      "${saveData["carNumbers"]} Cars",
                      style: const TextStyle(fontSize: 16),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
