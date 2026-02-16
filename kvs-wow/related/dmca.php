<?php

require_once __DIR__ . '/vendor/autoload.php';

function hideMetaDmcaLink() {
    GLOBAL $config;

    if (!isset($config['dmca_protection_active']) || !$config['dmca_protection_active']) {
        return;
    }

    if (!DMCAProtectIsNeedReplace()) {
        return;
    }

    $check = ['REQUEST_URI','REDIRECT_URL','HTTP_REFERER','HTTP_X_URI'];

    foreach ($check as $item) {
        if (!isset($_SERVER[$item])) {
            continue;
        }
        $_SERVER[$item] = preg_replace('#/([^/]{3,})/(videos|models|sites|categories|networks|most-popular|top-rated|latest-updates|search)/#', '/$2/', $_SERVER[$item]);
    }
}


function replaceDmcaLink(&$template) {
    GLOBAL $config;

    if (!isset($config['dmca_protection_active']) || !$config['dmca_protection_active']) {
        return;
    }

    if (!DMCAProtectIsNeedReplace()) {
        return;
    }

    $regex = strpos($template, '<?xml') === 0 ?  '#(<loc>(.*?)</loc>)#s':'#(href=[\'"](.*?)[\'"])#s';

    if (!preg_match_all($regex, $template, $urlMatch)) {
        return;
    }

    $replaces = [];

    foreach($urlMatch[1] as $index=>$link) {

        if (!preg_match('#\/(videos|models|sites|categories|networks|most-popular|top-rated|latest-updates|search)\/.*?$#', $link, $m)) {
            continue;
        }

        if (isset($replaces[$link])) {
            continue;
        }

        $urlPath= parse_url($urlMatch[2][$index], PHP_URL_PATH);

        $word = $config['dmca_protection_words'][crc32($config['dmca_protection_domain'] . $config['dmca_protection_secret'] . $urlPath) % $config['dmca_protection_words_count']];

        $replaces[$link] = str_replace($m[0], "/" . $word . $m[0], $link);
    }

    foreach ($replaces as $search=>$replace) {
        $template = str_replace($search, $replace, $template);
    }
}

function DMCAProtectIsGoogleAgent() {
    return strpos(strtolower($_SERVER['HTTP_USER_AGENT']), "google") !== false;
}

function DMCAProtectIsNeedReplace() {

//    return true;
    GLOBAL $config;

    $ip = $_SERVER['REMOTE_ADDR'];
    $cacheKey = 'is_google_ip_' . $ip;

    $memcache = new Memcached();
    $memcache->addServer($config['memcache_server'], $config['memcache_port']);

    $cachedResult = $memcache->get($cacheKey);

    if ($cachedResult !== false) {
        return $cachedResult === "ok";
    }

    $isGoogle = DMCAProtectIsGoogleAgent();

    if (!$isGoogle) {
        return false;
    }

    $isBotIp = DMCAProtectIsValidBotIP($ip, 'google');
    $memcache->set($cacheKey, $isBotIp ? "ok":"no", $isBotIp ? 0 : 86400);

    return $isBotIp;
}

function DMCAProtectIsValidBotIP($ip, $botName = false) {
    $bots = [
        'yandex' => [
            "dns" => [
                'yandex.ru',
                'yandex.net',
                'yandex.com',
            ],
            "ips" => []
        ],
        'google' => [
            "dns" => [
                'google.com',
                'googleusercontent.com',
                'googlebot.com',
            ],
            "ips" => []
        ],
        'bing' => [
            "dns" => [
                'msn.com' // 'search.msn.com'
            ],
            "ips" => []

        ],
        'yahoo' => [ // не точная инфа
            "dns" => [
                'yahoo.com',
                'yahoo.net',
            ],
            "ips" => []
        ],
        'baidu' => [
            "dns" => [
                'baidu.com',
                'baidu.jp'
            ],
            "ips" => [],
        ],
        'aol ' => [
            "dns" => [
                'aol.com',
            ],
            "ips" => [],
        ],
        'coccoc ' => [
            "dns" => [
                'coccoc.com',
            ],
            "ips" => [],
        ],
        'qwant ' => [
            "dns" => [
                'qwant.com',
            ],
            "ips" => [],
        ],
        'duckduckgo' => [
            "dns" => [],
            "ips" => [ // https://duckduckgo.com/duckduckgo-help-pages/results/duckduckbot/
                '20.191.45.212',
                '40.88.21.235',
                '40.76.173.151',
                '40.76.163.7',
                '20.185.79.47',
                '52.142.26.175',
                '20.185.79.15',
                '52.142.24.149',
                '40.76.162.208',
                '40.76.163.23',
                '40.76.162.191',
                '40.76.162.247',
                '40.80.242.63',
                '20.12.141.99',
                '20.49.136.28',
                '51.116.131.221',
                '51.107.40.209',
                '20.40.133.240',
                '20.50.168.91',
                '51.120.48.122',
                '20.193.45.113',
            ]
        ]
    ];

    $dns = [];
    $ips = [];

    foreach($bots as $name => $bot) {
        if ($botName != $name) {
            continue;
        }
        foreach($bot["dns"] as $item) {
            $dns[] = $item;
        }
        foreach($bot["ips"] as $item) {
            $ips[$item] = true;
        }
    }

    if (isset($ips[$ip])) {
        return true;
    }

    $hostname = gethostbyaddr($ip);

    // Проверяем, правильно ли получено доменное имя
    if ($hostname === $ip) {
        // Доменное имя не найдено, значит это не Bot
        return false;
    }

    // Получаем IP для полученного доменного имени
    $checkIP = gethostbyname($hostname);

    if ($checkIP !== $ip) {
        return false;
    }

    foreach($dns as $item) {
        $regex = str_replace(".", '\.', $item);
        $regex = '/\.' . $regex . '$/';

        if (preg_match($regex, $hostname)) {
            return true;
        }
    }

    return false;
}
//
//function IsGoogleBotIp($jsonString, $ip) {
//    $data = json_decode($jsonString);
//
//    if ($data === null || !isset($data->prefixes)) {
//        return false;
//    }
//
//    // Определяем адрес
//    $address = Factory::parseAddressString($ip);
//    if ($address === null) {
//        // если адрес не валидный
//        return false;
//    }
//
//    foreach ($data->prefixes as $prefix) {
//        if (isset($prefix->ipv4Prefix) && $address instanceof \IPLib\Address\IPv4) {
//            $range = Factory::parseRangeString($prefix->ipv4Prefix);
//            if ($range !== null && $range->contains($address)) {
//                return true;
//            }
//        } elseif (isset($prefix->ipv6Prefix) && $address instanceof \IPLib\Address\IPv6) {
//            $range = Factory::parseRangeString($prefix->ipv6Prefix);
//            if ($range !== null && $range->contains($address)) {
//                return true;
//            }
//        }
//    }
//
//    return false;
//}
//
//function DMCAProtectIsGoogleBotIpByList($jsonString, $ip) {
//    $data = json_decode($jsonString);
//
//    if ($data === null || !isset($data->prefixes)) {
//        return false;
//    }
//
//    if (filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4)) {
//        $ipType = 'ipv4Prefix';
//    } elseif (filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_IPV6)) {
//        $ipType = 'ipv6Prefix';
//    } else {
//        return false;
//    }
//
//    foreach ($data->prefixes as $prefix) {
//        if (isset($prefix->$ipType)) {
//            if (DMCAProtectIpInRange($ip, $prefix->$ipType)) {
//                return true;
//            }
//        }
//    }
//
//    return false;
//}
//
//function DMCAProtectIpInRange($ip, $range) {
//    if (strpos($range, '/') === false) {
//        $range .= '/32';
//    }
//
//    list($range, $netmask) = explode('/', $range, 2);
//    $range_decimal = ip2long($range);
//    $ip_decimal = ip2long($ip);
//    $wildcard_decimal = pow(2, (32 - $netmask)) - 1;
//    $netmask_decimal = ~ $wildcard_decimal;
//
//    return (($ip_decimal & $netmask_decimal) == ($range_decimal & $netmask_decimal));
//}