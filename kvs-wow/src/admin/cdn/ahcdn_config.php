<?php

$api_user = 'peterviv-api'; # for invalidation
$api_password = 'umcharyoiwynder8'; # for invalidation

$hls = false;
$domain = 'https://fpvcdn.com';
$prefix = 'a/';  # for invalidation
$secret = '7okgerryimshUlka';
$expire = 3600;         # in seconds (check your server uses GMT (UTC) timezone)
$bitrate = '3.0';       # fixed speed: '400K' for Kbit/s, '0.7M' for Mbit/s, '200000' (int) for byte/s
                        # or relative speed: '1.1' (real) for 110% of video bitrate
$buffer = '3.0';        # fixed buffer (first bytes will be downloaded at unlimited speed): '450K', '0.45M', '450000' (int)
                        # or dynamic buffer: '3.0' (real) or '3s' for 3.0*speed bytes
$initial_buffer = '3.0';
#ip_limit = 3; #  min 1 , max 5 , number of different IPs can request same link 
$post_re =  array('#^.*\/(\d+\/\d+\/\d+(\_?[a-zA-Z0-9]+)?\.[a-zA-Z0-9]{2,4}).*$#', '$1');

$lock_ip = true;        # set true to lock url to surfer ip
#$log_file = "/home/user/domain.com/admin/cdn/log.txt"; 

$geo_specific = [
    "IN" => [
        "bitrate" => '1.5',
        "buffer" => '1.5',
        "initial_buffer" => '1.5',
    ],

    "RU" => [
        "bitrate" => '1.5',
        "buffer" => '1.5',
        "initial_buffer" => '1.5',
    ]

    // "TR" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "BR" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "EG" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "PK" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "MX" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "IQ" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "ID" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "MA" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],
    // "CO" => [
    //     "bitrate" => '1024',
    //     "buffer" => '0',
    //     "initial_buffer" => '0',
    // ],

];
// $geo_specific['IN']['bitrate'] = '1.5';
// $geo_specific['IN']['buffer'] = '7.0';

$blacklist = []; //["IN", "TR", "BR", "EG", "PK", "MX", "IQ", "ID", "MA", "CO"];
$geoCF = $_SERVER['HTTP_CF_IPCOUNTRY'];
if (in_array($geoCF, $blacklist)) {
    $hls = false;
}
#$do_no_redirect = array('m.domain.com'=>'1'); # do not redirect domain to CDN (mobile version, etc...)
//IN - india
?>
