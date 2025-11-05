import 'package:flutter/material.dart';
import 'api_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biodata App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BiodataPage(),
    );
  }
}

class BiodataPage extends StatefulWidget {
  @override
  _BiodataPageState createState() => _BiodataPageState();
}

class _BiodataPageState extends State<BiodataPage> {
  final ApiService apiService = ApiService();
  List<dynamic> biodata = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    try {
      final data = await apiService.getBiodata();
      setState(() {
        biodata = data;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar Biodata")),
      body: biodata.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: biodata.length,
              itemBuilder: (context, index) {
                final item = biodata[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(item['foto_url']),
                  ),
                  title: Text(item['nama']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text('Alamat: ${item['alamat']}'),
                      Text('Jenis Kelamin: ${item['jenis_kelamin']}'),
                      Text('Tanggal Lahir: ${item['tanggal_lahir']}'),
                      Text('Email: ${item['email']}'),
                      Text('Hobi: ${item['hobi']}'),
                    Text('other: ${item['other']}'),
                    ],
                  ),
                );
              },
            ),
    );
  }
}