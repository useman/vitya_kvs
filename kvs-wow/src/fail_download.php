<?php

// Определяем реальный IP клиента, если используется Cloudflare или другие proxy
if (isset($_SERVER['HTTP_CF_CONNECTING_IP'])) {
    $_SERVER['ORIG_REMOTE_ADDR'] = $_SERVER['REMOTE_ADDR'];
    $_SERVER['REMOTE_ADDR'] = $_SERVER['HTTP_CF_CONNECTING_IP'];
} elseif (isset($_SERVER['HTTP_X_FORWARDED_FOR'])) {
    $_SERVER['ORIG_REMOTE_ADDR'] = $_SERVER['REMOTE_ADDR'];
    $_SERVER['REMOTE_ADDR'] = $_SERVER['HTTP_X_FORWARDED_FOR'];
    if (strpos($_SERVER['REMOTE_ADDR'], ',') !== false) {
        $_SERVER['REMOTE_ADDR'] = trim(substr($_SERVER['REMOTE_ADDR'], 0, strpos($_SERVER['REMOTE_ADDR'], ',')));
    }
} elseif (isset($_SERVER['HTTP_X_REAL_IP'])) {
    $_SERVER['ORIG_REMOTE_ADDR'] = $_SERVER['REMOTE_ADDR'];
    $_SERVER['REMOTE_ADDR'] = $_SERVER['HTTP_X_REAL_IP'];
}

header('Content-Type: text/plain; charset=utf-8');

// Проверка обязательного параметра url
if (!isset($_GET['url'])) {
    http_response_code(400);
    exit('error1');
}

$urlEncoded = $_GET['url'];
$urlDecoded = base64_decode($urlEncoded, true);
if ($urlDecoded === false) {
    $urlDecoded = $urlEncoded;
}

// Дополнительные параметры, передаваемые из JS (страница, реферал, user agent)
$page      = isset($_GET['page']) ? $_GET['page'] : '';
$referrer  = isset($_GET['ref'])  ? $_GET['ref']  : '';
$userAgent = isset($_GET['ua'])   ? $_GET['ua']   : '';
$error =     isset($_GET['error'])   ? $_GET['error']   : '';

$clientIp = $_SERVER['REMOTE_ADDR'];
$timestamp = date('Y-m-d H:i:s');

// Формирование строки лога
$logEntry = sprintf("%s [%s] IP: %s - URL: %s", $error, $timestamp, $clientIp, $urlDecoded);
if (!empty($page)) {
    $logEntry .= sprintf(" - PAGE: %s", $page);
}
if (!empty($referrer)) {
    $logEntry .= sprintf(" - REF: %s", $referrer);
}
if (!empty($userAgent)) {
    $logEntry .= sprintf(" - UA: %s", $userAgent);
}
$logEntry .= "\n";

// Путь к файлу лога
$logFile = __DIR__ . '/admin/logs/failed_downloads.txt';

// Сохранение данных в лог
if (file_put_contents($logFile, $logEntry, FILE_APPEND | LOCK_EX) === false) {
    http_response_code(400);
    exit('error2');
}

echo 'ok';
?>
