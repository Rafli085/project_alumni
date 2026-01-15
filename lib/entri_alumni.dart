import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'globals.dart';
import 'alumni.dart';

class EntriAlumni extends StatefulWidget {
  final String? nim;
  EntriAlumni({super.key, this.nim});
  @override
  State createState() => EntriAlumniState();
}

class EntriAlumniState extends State<EntriAlumni> {
  final ImagePicker picker = ImagePicker();
  late String nimEdit;
  late bool modeEdit;
  late String nim, nmAlumni, prodi, tmptLahir, tglLahir, alamat, noHp, strFoto;
  late int thnLulus;
  Uint8List? gambarFoto;
  late TextEditingController ctrlTglLahir;
  late TextEditingController ctrlThnLulus;

  @override
  void initState() {
    super.initState();
    nimEdit = widget.nim ?? "";
    modeEdit = nimEdit.isNotEmpty;
    var alumniEdit = modeEdit 
        ? daftarAlumni.firstWhere((a) => a.nim == nimEdit, orElse: () => Alumni()) 
        : Alumni();

    nim = modeEdit ? alumniEdit.nim : "";
    nmAlumni = modeEdit ? alumniEdit.nmAlumni : "";
    prodi = modeEdit ? alumniEdit.prodi : "Program Studi";
    tmptLahir = modeEdit ? alumniEdit.tmptLahir : "";
    tglLahir = modeEdit ? alumniEdit.tglLahir : "";
    alamat = modeEdit ? alumniEdit.alamat : "";
    noHp = modeEdit ? alumniEdit.noHp : "";
    thnLulus = modeEdit ? alumniEdit.thnLulus : 0;
    strFoto = modeEdit ? alumniEdit.foto : "";

    ctrlTglLahir = TextEditingController(text: tglLahir);
    ctrlThnLulus = TextEditingController(text: modeEdit ? "$thnLulus" : "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(modeEdit ? "Edit Data Alumni" : "Entri Data Alumni"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            TextFormField(
              initialValue: nim, 
              decoration: InputDecoration(labelText: "NIM"),
              readOnly: modeEdit,
              onChanged: (v) => nim = v,
            ),
            TextFormField(
              initialValue: nmAlumni,
              decoration: InputDecoration(labelText: "Nama Alumni"),
              onChanged: (v) => nmAlumni = v,
            ),
            DropdownButton<String>(
              isExpanded: true,
              value: prodi,
              items: ["Program Studi", "Sistem Informasi", "Teknik Informatika", "Bisnis Digital", "Manajemen Informatika"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => prodi = v!),
            ),
            TextFormField(
              initialValue: tmptLahir,
              decoration: InputDecoration(labelText: "Tempat Lahir"),
              onChanged: (v) => tmptLahir = v,
            ),
            TextFormField(
               controller: ctrlTglLahir,
               decoration: InputDecoration(labelText: "Tanggal Lahir (YYYY-MM-DD)"),
               readOnly: true,
               onTap: () async {
                 DateTime? picked = await showDatePicker(
                   context: context, 
                   initialDate: DateTime.now(), 
                   firstDate: DateTime(1900), 
                   lastDate: DateTime.now()
                 );
                 if(picked != null) {
                   String fmt = "${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}";
                   ctrlTglLahir.text = fmt;
                   tglLahir = fmt;
                 }
               },
            ),
            TextFormField(
              initialValue: alamat,
              decoration: InputDecoration(labelText: "Alamat"),
              maxLines: 3,
              onChanged: (v) => alamat = v,
            ),
            TextFormField(
              initialValue: noHp,
              decoration: InputDecoration(labelText: "No HP"),
              keyboardType: TextInputType.phone,
              onChanged: (v) => noHp = v,
            ),
            TextFormField(
              controller: ctrlThnLulus,
              decoration: InputDecoration(labelText: "Tahun Lulus"),
              keyboardType: TextInputType.number,
              onChanged: (v) => thnLulus = int.tryParse(v) ?? 0,
            ),
            SizedBox(height: 15),
            ElevatedButton(
              child: Text("Pilih Foto"),
              onPressed: () async {
                 final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                 if(image != null) {
                   var bytes = await image.readAsBytes();
                   setState(() {
                     gambarFoto = bytes;
                     strFoto = base64Encode(bytes);
                   });
                 }
              },
            ),
            SizedBox(height: 10),
            if(gambarFoto != null) Image.memory(gambarFoto!, height: 150)
            else if(modeEdit) Image.network("$urlGambar$nimEdit.jpeg", height: 150, errorBuilder: (c,o,s) => Text("Tidak ada foto")),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, foregroundColor: Colors.white),
              child: Text("Simpan Data"),
              onPressed: () async {
                var obj = Alumni(
                  nim: nim, nmAlumni: nmAlumni, prodi: prodi, 
                  tmptLahir: tmptLahir, tglLahir: tglLahir, 
                  alamat: alamat, noHp: noHp, 
                  thnLulus: thnLulus, foto: strFoto
                );
                
                String msg = "";
                if(modeEdit) msg = await obj.ubah(context, nimEdit);
                else msg = await obj.simpan(context);
                
                Navigator.pop(context, msg);
              },
            )
          ],
        ),
      ),
    );
  }
}