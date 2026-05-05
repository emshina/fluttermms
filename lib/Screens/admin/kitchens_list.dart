import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class KitchenListScreen extends StatefulWidget {
  @override
  _KitchenListScreenState createState() => _KitchenListScreenState();
}

class _KitchenListScreenState extends State<KitchenListScreen> {

  List kitchens = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchKitchens();
  }

  void fetchKitchens() async {
    final res = await AuthService.getKitchens();

    setState(() {
      kitchens = res;
      loading = false;
    });
  }

  void deleteKitchen(int id) async {
    await AuthService.deleteKitchen(id);
    fetchKitchens();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kitchens")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: kitchens.length,
              itemBuilder: (context, index) {

                final k = kitchens[index];

                return ListTile(
                  title: Text(k["kitchen_name"]),
                  subtitle: Text(
                    "${k["location"]} | Manager: ${k["manager_name"] ?? "None"}"
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            "/edit-kitchen",
                            arguments: k,
                          );
                        },
                      ),

                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteKitchen(k["id"]),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}