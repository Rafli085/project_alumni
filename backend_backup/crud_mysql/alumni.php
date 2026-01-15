<?php
// alumni.php
$koneksi = mysqli_connect("localhost", "root", "", "perguruan_tinggi"); // [cite: 7]

$aksi = $_POST["aksi"]; // [cite: 7]

// Ambil data POST jika bukan aksi hapus/tampil untuk efisiensi
if($aksi != "tampil" && $aksi != "hapus") {
    $nim = $_POST["nim"];
    $nm_alumni = $_POST["nm_alumni"];
    $prodi = $_POST["prodi"];
    $tmpt_lahir = $_POST["tmpt_lahir"];
    $tgl_lahir = $_POST["tgl_lahir"];
    $alamat = $_POST["alamat"];
    $no_hp = $_POST["no_hp"];
    $thn_lulus = $_POST["thn_lulus"];
    $foto = $_POST["foto"];
} else if ($aksi == "hapus") {
    $nim = $_POST["nim"];
}

switch($aksi) {
    case "tampil":
        $sql = "select * from alumni order by nm_alumni";
        $result = mysqli_query($koneksi, $sql);
        $data = [];
        while($row = mysqli_fetch_assoc($result)) $data[] = $row;
        echo json_encode($data);
        break; // [cite: 8, 23, 24]

    case "simpan":
        $sql = "insert into alumni values ('$nim', '$nm_alumni', '$prodi', '$tmpt_lahir', '$tgl_lahir', '$alamat', '$no_hp', '$thn_lulus')";
        $result = mysqli_query($koneksi, $sql);
        if($result) {
            if (!empty($foto)) file_put_contents("foto/$nim.jpeg", base64_decode($foto));
            echo "berhasil";
        } else echo "gagal";
        break; // [cite: 24, 25]

    case "ubah":
        $sql = "update alumni set nm_alumni = '$nm_alumni', prodi = '$prodi', tmpt_lahir = '$tmpt_lahir', tgl_lahir = '$tgl_lahir', alamat = '$alamat', no_hp = '$no_hp', thn_lulus = '$thn_lulus' where nim = '$nim'";
        $result = mysqli_query($koneksi, $sql);
        if($result) {
            if (!empty($foto)) file_put_contents("foto/$nim.jpeg", base64_decode($foto));
            echo "berhasil";
        } else echo "gagal";
        break; // [cite: 63, 64, 75]

    case "hapus":
        $sql = "delete from alumni where nim = '$nim'";
        $result = mysqli_query($koneksi, $sql);
        // Hapus file foto juga jika ada
        if ($result) {
             if (file_exists("foto/$nim.jpeg")) unlink("foto/$nim.jpeg");
             echo "berhasil";
        } else {
             echo "gagal";
        }
        break; // [cite: 77, 78]
}
?>