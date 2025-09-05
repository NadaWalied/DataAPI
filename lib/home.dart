
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';



class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  String? image;

  Future<void> getData() async {
    Dio dio = Dio();
    var response = await dio.get("https://catfact.ninja/fact");
    var data = response.data;
    setState(() {
      image = data["fact"];
    });
    print(response.data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("API"),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(image ?? "No data yet"),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              getData();
            },
            child: const Text("Get Data"),
          ),
        ],
      ),
    );
  }
}
