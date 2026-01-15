import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'globals.dart';
import 'alumni.dart';
import 'entri_alumni.dart';
import 'cetak_album.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: MainApp()
));

class MainApp extends StatefulWidget {
  @override
  State createState() => MainAppState();
}

class MainAppState extends State<MainApp> {
  Alumni alumniModel = Alumni();

  @override
  void initState() {
    super.initState();
    inisialisasi();
  }

  Future<void> inisialisasi() async {
    try {
      ip = await rootBundle.loadString("assets/ip.txt");
      ip = ip.trim();
      urlApi = "http://$ip/crud_mysql/alumni.php";
      urlGambar = "http://$ip/crud_mysql/foto/";
      setState(() {});
    } catch (e) {
      print("Error baca IP: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("E-Book Alumni XYZ"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.print),
            tooltip: "Cetak PDF",
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CetakAlbum())),
          ),
          IconButton(icon: Icon(Icons.refresh), onPressed: () => setState((){})),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () async {
           var res = await Navigator.push(context, MaterialPageRoute(builder: (_) => EntriAlumni()));
           if(res != null) {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
             setState((){});
           }
        },
      ),
      body: ip == "" ? Center(child: CircularProgressIndicator()) : FutureBuilder(
        future: alumniModel.tampil(context),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text("Gagal memuat data: ${snapshot.error}\nCek IP dan Server"));
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text("Aksi")),
                  DataColumn(label: Text("Foto")),
                  DataColumn(label: Text("NIM")),
                  DataColumn(label: Text("Nama")),
                  DataColumn(label: Text("Prodi")),
                ],
                rows: daftarAlumni.map((a) {
                  return DataRow(cells: [
                    DataCell(Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.orange),
                          onPressed: () async {
                            var res = await Navigator.push(context, MaterialPageRoute(builder: (_) => EntriAlumni(nim: a.nim)));
                            if(res != null) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
                              setState((){});
                            }
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => showDialog(
                            context: context, 
                            builder: (ctx) => AlertDialog(
                              title: Text("Hapus ${a.nmAlumni}?"),
                              actions: [
                                TextButton(child: Text("Batal"), onPressed: () => Navigator.pop(ctx)),
                                TextButton(child: Text("Hapus"), onPressed: () async {
                                  Navigator.pop(ctx);
                                  String msg = await a.hapus(context, a.nim);
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
                                  setState((){});
                                })
                              ],
                            )
                          ),
                        ),
                      ],
                    )),
                    DataCell(Image.network("$urlGambar${a.nim}.jpeg", width: 50, height: 50, fit: BoxFit.cover, errorBuilder: (c,o,s)=>Icon(Icons.person))),
                    DataCell(Text(a.nim)),
                    DataCell(Text(a.nmAlumni)),
                    DataCell(Text(a.prodi)),
                  ]);
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}