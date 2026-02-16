<?php

$links = [
    'https://developers.google.com/static/search/apis/ipranges/googlebot.json',
    'https://developers.google.com/static/search/apis/ipranges/special-crawlers.json',
    'https://developers.google.com/static/search/apis/ipranges/user-triggered-fetchers.json',
    'https://www.gstatic.com/ipranges/goog.json',
];

$result = [];

foreach ($links as $link) {
    $data = false;

    try {
        $data = file_get_contents($link);
    }catch (\Exception $e) {
        continue;
    }

    if ($data === false) {
        continue;
    }

    try{
        $json = json_decode($data);

        $result = array_merge($result, $json->prefixes);
    }catch (\Exception $e) {
    }

    file_put_contents( __DIR__ . '/data/bots.json', json_encode($result, JSON_PRETTY_PRINT));
}