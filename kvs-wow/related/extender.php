<?php


function extender_layer($page_content, $page_id, $video_id, $is_deleted_forever)
{
    global $config;

    $project_path = $config['project_path'];

    extender_user_country_code($page_content);

    // If video is deleted
    if ($is_deleted_forever && $page_id == "view_video") {
        extender_deleted_forever($project_path, $page_content);
    }

    // If video is not deleted
    if (!$is_deleted_forever && $page_id == "view_video") {
        extender_related_videos_stats_grab($project_path, $video_id);
        extender_related_videos($project_path, $page_content, $video_id);
    }

    if ($page_id == "videos_list_latest") {
        require_once($config['project_path'] . '/../related/trending.php');
        TrendingSavePreviews($page_content);
    }

    if($page_id == "index") {
        extender_trending_videos($project_path, $page_content);
    }

    replaceDmcaLink($page_content);

    return $page_content;
}

function extender_related_videos_stats_grab($project_path, $video_id) {
    require_once($project_path . '/../related/test.php');

    $currentVideoId = $video_id;

    $parsedReferer = parse_url($_SERVER['HTTP_REFERER']);

    $isFromIndex = (isset($parsedReferer['path']) && ($parsedReferer['path'] == '/' || $parsedReferer['path'] == ''));

    if (!isset($_SERVER['HTTP_REFERER'])) {
        $isFromIndex = false;
    }

    if (
        // Index
        $isFromIndex ||
        // Last updates
        (isset($_SERVER['HTTP_REFERER']) && preg_match('#/latest-updates/#', $_SERVER['HTTP_REFERER'], $m))
    ) {
        require_once($project_path . '/../related/trending.php');
        $lastUpdateMaxLifeTime = 1;
        $keyId = "id_$currentVideoId";

        $_SESSION["last_click_updates_keys"] = $_SESSION["last_click_updates_keys"] ?? [];

        $currentTime = time();
        $lastClickTime = $_SESSION["last_click_updates_keys"][$keyId] ?? 0;
        $timeSinceLastClick = $currentTime - $lastClickTime;

        if ($timeSinceLastClick >= $lastUpdateMaxLifeTime) {
            $_SESSION["last_click_updates_keys"][$keyId] = $currentTime;
            TrendingSaveClick($currentVideoId, $isFromIndex);
        }

        // Отчищаем старые записи > суток
        foreach ($_SESSION["last_click_updates_keys"] as $key => $value) {
            if ($currentTime - $value >= $lastUpdateMaxLifeTime) {
                unset($_SESSION["last_click_updates_keys"][$key]);
            }
        }
    }

    if (isset($_SERVER['HTTP_REFERER']) && preg_match('#videos/([^/]+)/#', $_SERVER['HTTP_REFERER'], $m)) {

        $refVideoId = preg_match('#videos/[0-9]+/([^/]+)/#', $_SERVER['HTTP_REFERER']) ? $m[1] : UtilsGetVideoIdByDir($m[1]);
        $relatedMaxLifeTime = 86400;

        $keyRelatedId = "{$refVideoId}_{$currentVideoId}";

        $_SESSION["last_related_keys"] = $_SESSION["last_related_keys"] ?? [];

        $currentTime = time();
        $lastClickTime = $_SESSION["last_related_keys"][$keyRelatedId] ?? 0;
        $timeSinceLastClick = $currentTime - $lastClickTime;

        // Шлем клик, если его еще не было или он старше суток
        if ($timeSinceLastClick >= $relatedMaxLifeTime) {
            $_SESSION["last_related_keys"][$keyRelatedId] = $currentTime;
            apiSetClick($refVideoId, $currentVideoId);
        }

        // Отчищаем старые записи > суток
        foreach ($_SESSION["last_related_keys"] as $key => $value) {
            if ($currentTime - $value >= $relatedMaxLifeTime) {
                unset($_SESSION["last_related_keys"][$key]);
            }
        }
    }
}

function extender_trending_videos($project_path, &$page_content) {
    require_once($project_path . '/../related/trending.php');

    $trendingVideosTpl = TrendingVideos();

    $page_content = str_replace('<!--TRENDING_VIDEOS_DO-NOT-REMOVE-->', $trendingVideosTpl, $page_content);
}

function extender_user_country_code(&$page_content)
{
    
    $country = $_SERVER['HTTP_CF_IPCOUNTRY'] ?? 'UNK';

    if ($_SERVER['REMOTE_ADDR'] == '49.12.187.7') {
        $country = "IN";
    }

    $page_content = str_replace(
        '<!--USER_COUNTRY_CODE_DO_NOT_REMOVE-->',
        '<meta name="user-country" id="user-country" content="'.$country.'">',
        $page_content);
}

function extender_related_videos($project_path, &$page_content, $video_id) {
    require_once($project_path . '/../related/test.php');

    $related = getRelatedVideosPrepared($video_id);
    $relatedTmp = getRelatedVideosTmp($related);

    $page_content = str_replace('<!--RELATED_VIDEOS_DO-NOT-REMOVE-->', $relatedTmp, $page_content);
    $page_content = str_replace('<!--RELATED_VIDEOS_VIDEO_ID_DO-NOT-REMOVE-->', $video_id, $page_content);
}

function extender_deleted_forever($project_path, &$page_content)
{
    $page_content = preg_replace('#<div class="player">(.+?)</div>\s+<div class="video-info">#s', '<div class="player"> <div class="player-holder">
    <div class="player-wrap">
        <div class="player-wrap__wrap" data-time="0" style="padding-bottom: false;">
            <img src="/img/404_player.png" class="player_404"style="position: absolute;top: 0;left: 0;width: 100%;height: 100%;">
        </div>
    </div>
</div>  </div><div class="video-info">', $page_content);
    $page_content = preg_replace('#(<a\s+class="info-buttons__download".+?<span>\w+</span></a>)#su', '', $page_content);
    $page_content = preg_replace('#(<div\s+class="rating-container voters".+?<span>[^<]+</span></div>\s+</div>)#su', '', $page_content);
    $page_content = preg_replace('#(<div\s+class="load-more">\s+<a href="\#load-related".+?<i class="icon-down"></i>\s+</a>\s+</div>)#s', '', $page_content);
    $page_content = preg_replace('#(<div\s+class="headline">\s+<h2>[^<]+</h2>\s+</div>)#su', '', $page_content);

    $page_content = str_replace('<!--RELATED_VIDEOS_DO-NOT-REMOVE-->', '<!--TRENDING_VIDEOS_DO-NOT-REMOVE-->', $page_content);

    require_once($project_path . '/../related/trending.php');
    $trendingVideosTpl = TrendingVideos();
    $page_content = str_replace('<!--TRENDING_VIDEOS_DO-NOT-REMOVE-->', $trendingVideosTpl, $page_content);
}