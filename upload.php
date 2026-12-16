<?php
if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !isset($_FILES['my_file'])) {
    header('Location: index.html');
    exit;
}

$file = $_FILES['my_file'];

if ($file['error'] !== UPLOAD_ERR_OK) {
    die("Σφάλμα κατά το ανέβασμα (Κωδικός: " . $file['error'] . ")");
}

$uploadDir = __DIR__ . '/uploads/';
if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0775, true);
}

$cleanName = preg_replace('/[^a-zA-Z0-9._-]/', '_', basename($file['name']));
$safeName = time() . '_' . $cleanName;
$destination = $uploadDir . $safeName;

if (move_uploaded_file($file['tmp_name'], $destination)) {
    echo "<h3>Το αρχείο ανέβηκε επιτυχώς!</h3>";
    echo "<p><a href='uploads/" . rawurlencode($safeName) . "' target='_blank'>Άνοιγμα αρχείου</a></p>";
   
} else {
    echo "Αποτυχία αποθήκευσης αρχείου.";
}
?>
