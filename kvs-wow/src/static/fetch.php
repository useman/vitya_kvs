<?php
exit();
header('Content-Type: text/plain; charset=utf-8');

// Проверка обязательного параметра url
if (!isset($_GET['s'])) {
    http_response_code(400);
    exit('error-0');
}

$sEncoded = $_GET['s'];
$sDecoded = base64_decode($sEncoded);

if ($sDecoded === false) {
    http_response_code(400);
    exit('error-1');
}

$timestamp = date('Y-m-d H:i:s');

// Путь к файлу лога
$logFile = __DIR__ . '/../admin/logs/fetch_errors.txt';

// Сохранение данных в лог
if (file_put_contents($logFile, $sDecoded . PHP_EOL, FILE_APPEND | LOCK_EX) === false) {
    http_response_code(400);
    exit('error-2');
}

echo 'ok';
?>