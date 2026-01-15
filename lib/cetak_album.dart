import 'dart:typed_data'; // <--- PENTING: Untuk memperbaiki error Uint8List
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw; // <--- PENTING: Agar pw.Document() dikenali
import 'package:printing/printing.dart';
import 'package:flutter/material.dart';
import 'alumni.dart'; // Pastikan file ini ada

class CetakAlbum extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cetak Album Alumni")),
      body: PdfPreview(
        build: (format) => _generatePdf(format),
      ),
    );
  }

  Future<Uint8List> _generatePdf(PdfPageFormat format) async {
    final pdf = pw.Document(); // Error di sini akan hilang jika import 'as pw' ada di atas
    
    pdf.addPage(
      pw.MultiPage(
        pageFormat: format,
        build: (context) => [
           pw.Header(level: 0, child: pw.Text("ALBUM ALUMNI UNIVERSITAS XYZ", style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold))),
           pw.SizedBox(height: 20),
           pw.Table(
             border: pw.TableBorder.all(),
             children: daftarAlumni.map((alumni) {
                int idx = daftarAlumni.indexOf(alumni);
                return pw.TableRow(
                  children: [
                    pw.Container(
                      padding: pw.EdgeInsets.all(5),
                      height: 80, 
                      child: (daftarFoto.length > idx && daftarFoto[idx].isNotEmpty) 
                        ? pw.Image(pw.MemoryImage(daftarFoto[idx])) 
                        : pw.Text("No Foto")
                    ),
                    pw.Padding(padding: pw.EdgeInsets.all(5), child: pw.Text("NIM: ${alumni.nim}\nNama: ${alumni.nmAlumni}\nProdi: ${alumni.prodi}")),
                    pw.Padding(padding: pw.EdgeInsets.all(5), child: pw.Text("Lahir: ${alumni.tmptLahir}, ${alumni.tglLahir}\nHP: ${alumni.noHp}")),
                  ]
                );
             }).toList(), // Pastikan ada .toList() di sini
           )
        ]
      ),
    );

    return pdf.save();
  }
}