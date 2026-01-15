<?php
$host = gethostname();
$ip = gethostbyname($host);
?>
<html>
<head><title>Login Admin</title></head>
<body>
<?php

$path = "C:\\Users\\Pongo\\project_alumni\\assets\\ip.txt";

if(file_put_contents($path, $ip)) {
    echo "<h1>Sukses! IP: $ip</h1>";
    echo "Anda boleh menutup halaman ini sekarang";
} else {
    echo "<h1>Gagal!</h1>";
}
?>
</body>
</html>