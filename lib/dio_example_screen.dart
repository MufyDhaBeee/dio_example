import 'package:dio/dio.dart';
import 'package:dio_example/dio_example_mode.dart';
import 'package:flutter/material.dart';

class DioExampleScreen extends StatefulWidget {
  const DioExampleScreen({super.key});

  @override
  State<DioExampleScreen> createState() => _DioExampleScreenState();
}

class _DioExampleScreenState extends State<DioExampleScreen> {
  Future<DioExample> fetchDataFromApi() async {
    Dio dio = Dio();
    Response response = await dio.get(
      "https://reqres.in/api/collections/products/records",
      queryParameters: {"project_id": "31700"},
      options: Options(
        headers: {
          "x-api-key":
              "pro_a77caae2bfda36e5627bd9badecce20f44160db5d59b78d16c74e76b196e5caf",
        },
      ),
    );
    return DioExample.fromJson(response.data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<DioExample>(
        future: fetchDataFromApi(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.black, size: 50),
                  const SizedBox(height: 16),
                  const Text(
                    'Something went wrong',
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    snapshot.error.toString(),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          } else {
            final product = snapshot.data;

            if (product == null) {
              return const Center(
                child: Text('No data found', style: TextStyle(color: Colors.white)),
              );
            }

            final itemsList = product.data;

            return ListView.builder(
              itemCount: itemsList.length,
              itemBuilder: (context, index) {
                final item = itemsList[index];
                return Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  color: Colors.white70,
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.data.name.toString()),
                        Text(item.data.category.toString()),
                        Text('\$ ${item.data.price.toString()}'),
                        Text(item.data.inStock.toString()),

                      ],
                    ),
                  ),


                );
              },
            );
          }
          }

      ),

    );
  }
}
