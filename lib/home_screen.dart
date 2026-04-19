import 'package:flutter/material.dart';
import '/weather_service.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController controller = TextEditingController();

  List<String> cities = [
    "Hà Nội",
    "Hồ Chí Minh",
    "Đà Nẵng",
    "Tokyo",
    "Paris",
    "New York"
  ];

  List<String> filtered = [];

  WeatherService service = WeatherService();

  void search(String value) {
    setState(() {
      filtered = cities
          .where((c) => c.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  void goDetail(String city) async {
    var data = await service.getWeather(city);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(data: data),
      ),
    );
  }

  Widget buildCard(String city, double temp, String desc) {
    return GestureDetector(
      onTap: () => goDetail(city),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(city, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(desc),
              ],
            ),
            Text("$temp°C",
                style: const TextStyle(
                    fontSize: 18, color: Colors.blue)),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    filtered = cities;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFF4),
      appBar: AppBar(
        title: const Text("MSSV - Dự báo thời tiết"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔍 SEARCH
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    onChanged: search,
                    decoration: InputDecoration(
                      hintText: "Nhập tên thành phố (vd: Hà Nội)...",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.search, color: Colors.white),
                    onPressed: () => goDetail(controller.text),
                  ),
                )
              ],
            ),

            // 🔥 DROPDOWN GỢI Ý
            if (controller.text.isNotEmpty)
              Container(
                color: Colors.white,
                child: Column(
                  children: filtered
                      .map((e) => ListTile(
                            title: Text(e),
                            onTap: () {
                              controller.text = e;
                              setState(() => filtered = []);
                              goDetail(e);
                            },
                          ))
                      .toList(),
                ),
              ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Thành phố nổi bật",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            const SizedBox(height: 10),

            // 🔥 LIST
            Expanded(
              child: ListView(
                children: [
                  buildCard("Hà Nội", 32.0, "bầu trời quang đãng"),
                  buildCard("Hồ Chí Minh", 32.8, "mây thưa"),
                  buildCard("Đà Nẵng", 31.0, "quang đãng"),
                  buildCard("Tokyo", 20.3, "mây cụm"),
                  buildCard("Paris", 10.5, "mây cụm"),
                  buildCard("New York", 9.4, "quang đãng"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}