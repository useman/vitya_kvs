<?php

function UtilsGetVideoIdByDir($dir) {
    global $config, $kvs_db;

    if (is_null($dir)) {
        return 0;
    }

    $memcache = new Memcached();
    $memcache->addServer($config['memcache_server'], $config['memcache_port']);

    $cacheKey = "UtilsGetVideoIdByDir_{$config['project_name']}" . $dir;

    $cachedResult = $memcache->get($cacheKey);

    if ($cachedResult !== false) {
        return (string)$cachedResult;
    }

    $videoId = mr2number(sql_pr("select video_id from $config[tables_prefix]videos where dir=?", $dir));

    if ($videoId == 0) {
        return 0;
    }

    $memcache->set($cacheKey, $videoId, 86400);

    return (string)$videoId;
}