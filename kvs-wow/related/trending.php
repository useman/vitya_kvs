<?php

require_once __DIR__ . '/vendor/autoload.php';

use Jaybizzle\CrawlerDetect\CrawlerDetect;

if (!function_exists("smarty_modifier_traffic_format")) {
    function smarty_modifier_traffic_format($number)
    {
        global $lang;

        if ($number < 1000) {
            return "" . intval($number);
        }

        if ($number < 1000000) {
            $number /= 1000;
            return number_format($number, $number < 10 ? 1 : 0) . ($lang['traffic_format']['thousands'] ?? 'K');
        }

        $number /= 1000000;
        return number_format($number, $number < 10 ? 1 : 0) . ($lang['traffic_format']['millions'] ?? 'M');
    }
}
if (!function_exists("get_duration_splitted")) {
    function get_duration_splitted($duration)
    {
        $res = array();
        $res['minutes'] = ceil($duration / 60);
        $res['seconds'] = ceil($duration - ($res['minutes'] * 60));

        if ($res['seconds'] < 0) {
            $res['minutes'] = $res['minutes'] - 1;
            $res['seconds'] = $res['seconds'] + 60;
        }

        if ($res['minutes'] < 1) {
            $res['minutes'] = 0;
        }
        if ($res['seconds'] < 1) {
            $res['seconds'] = 0;
        }
        if ($res['seconds'] < 10) {
            $res['seconds'] = "0" . $res['seconds'];
        }

        $res['text'] = durationToHumanString($duration);
        return $res;
    }
}


// Не учитываются ролики, которые были деактивированы
// сделать кеш по video_id_video_id...
function TrendingVideos()
{
    global $config, $lang, $kvs_db;

    if (is_file("$config[project_path]/langs/default.php"))
    {
        include_once "$config[project_path]/langs/default.php";
    }

    $sql = <<<SQL
select
    ktvs_videos.video_id,
    ktvs_videos.server_group_id,
    ktvs_videos.is_private,
    ktvs_videos.status_id,
    ktvs_videos.is_hd,
    ktvs_videos.title,
    ktvs_videos.dir,
    ktvs_videos.file_formats,
    ktvs_videos.screen_main,
    ktvs_videos.duration,
    ktvs_videos.video_viewed,
	IFNULL(FLOOR((ktvs_videos.rating/ktvs_videos.rating_amount/5*100)), 0) as rating,
	(select IFNULL(GROUP_CONCAT( CONCAT(title, '|',dir) ),'') from ktvs_models_videos join ktvs_models on ktvs_models.model_id = ktvs_models_videos.model_id where ktvs_models_videos.video_id = trending_videos.video_id) as `models_str`,
	(SELECT count(*) FROM `ktvs_categories_videos` WHERE ktvs_categories_videos.category_id = 41 and ktvs_categories_videos.video_id = ktvs_videos.video_id) as is_4k,
    (SELECT count(*) FROM `ktvs_categories_videos` WHERE ktvs_categories_videos.category_id = 166966 and ktvs_categories_videos.video_id = ktvs_videos.video_id) as is_shemale,
	(SELECT title FROM `ktvs_content_sources` where ktvs_content_sources.content_source_id = ktvs_videos.content_source_id and ktvs_content_sources.status_id = 1) as source_title
    from trending_videos
        inner join ktvs_videos on ktvs_videos.video_id = trending_videos.video_id
    order by sort_id asc
    limit 10
SQL;

    $videos = mr2array(sql_pr($sql));

    for ($i = 0; $i < count($videos); $i++) {
//        $videos[$i]['view_page_url'] = "{$config['project_url']}/videos/{$videos[$i]['video_id']}/{$videos[$i]['dir']}/";
        $videos[$i]['view_page_url'] = $config['dmca_videos_hide_video_id'] ? "{$config['project_url']}/videos/{$videos[$i]['dir']}/" : "{$config['project_url']}/videos/{$videos[$i]['video_id']}/{$videos[$i]['dir']}/";
        $videos[$i]['dir_path'] = floor($videos[$i]['video_id'] / 1000) * 1000;
        $videos[$i]['duration_array'] = get_duration_splitted($videos[$i]['duration']);
        if ($videos[$i]['source_title']) {
            $videos[$i]['title'] = '[' . preg_replace('/\s+/', '', $videos[$i]['source_title']) . '] - ' . $videos[$i]['title'];
        }

        $models = explode(',', $videos[$i]['models_str']);
        $models = !is_array($models) ? [] : $models;
        $videos[$i]['models'] = [];

        for ($j = 0; $j < count($models); $j++) {
            if (strlen($models[$j]) < 1) {
                continue;
            }
            [$title, $dir] = explode('|', $models[$j]);
            $videos[$i]['models'][] = [
                'title' => $title,
                'view_page_url' => "{$config['project_url']}/models/{$dir}/",
            ];
        }
    }

    $tpl = <<<HTML
<div id="list_videos_videos_watched_right_now" class="new_page">
	<div class="headline">
		<h1> {$lang['videos']['list_title_watched_right_now']} </h1>
		<a class="more" href="{$lang['urls']['videos_most_popular_period']['video_viewed_week']}" aria-label="{$lang['videos']['related_videos_btn_more_videos']}">
			<span>{$lang['videos']['load_more']}</span>
		</a>
	</div>

	<div class="box">
        <div class="list-videos">
            <div class="thumb-grid" id="list_videos_videos_watched_right_now_items">
HTML;

    $ids = [];

    for ($i = 0; $i < count($videos); $i++) {
        $ids[] = $videos[$i]['video_id'];

        $imgPath = "https://img.{$config['project_name']}/{$videos[$i]['dir_path']}/{$videos[$i]['video_id']}/medium@2x/1.jpg";
        $previewPath = "https://cast.{$config['project_name']}/preview/{$videos[$i]['video_id']}.mp4";
        $isHd = $videos[$i]['is_hd'] ? '<span class="is-hd">HD</span>' : '';
        $duration = $videos[$i]['duration_array']['minutes'] > 19 ? $lang['videos']['list_label_full'] . ' ' . $videos[$i]['duration_array']['text'] : $videos[$i]['duration_array']['text'];
//        $duration = $videos[$i]['custom1'];
        $views = smarty_modifier_traffic_format($videos[$i]['video_viewed']);
        $rating = $videos[$i]['rating'];

        $models = '';

        if (count($videos[$i]['models']) > 0) {
            $models = '<div class="models">';
            foreach ($videos[$i]['models'] as $model) {
                $models .= <<<HTML
                <a class="models__item" href="{$model['view_page_url']}">{$model['title']}</a>
HTML;
            }
            $models .= '</div>';
        }

        $is4k = "";
        if ($videos[$i]['is_4k']) {
            $is4k = <<<HTML
			<div class="k4">
                <svg class="icon icon-4k-thumb" style="color: #000;"><use xlink:href="#icon-4k-thumb"></use></svg>
			</div>
HTML;
        }

        $isShemale = "";
        if ($videos[$i]['is_shemale']) {
            $isShemale = <<<HTML
            <div class="shemale">
                <svg class="icon icon-shemale"><use xlink:href="#icon-shemale"></use></svg>
            </div>
HTML;
        }

        $tpl .= <<<HTML
    <div class="item thumb-grid-item">
        <a href="{$videos[$i]['view_page_url']}" target="_blank" title="{$videos[$i]['title']}">
            <div class="img thumb__img" data-preview="{$previewPath}">
                <img loading="lazy" class="thumb lazyload" src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-src="{$imgPath}" alt="{$videos[$i]['title']}" width="0" height="0">
                <!-- <img loading="lazy" class="thumb lazyloaded" src="{$imgPath}" data-src="{$imgPath}" alt="{$videos[$i]['title']}" width="0" height="0" style="display: block;"> -->
                {$isHd}
                <span class="duration"> {$duration} </span>
            </div>
        </a>
        <div class="item-info">
            <a href="{$videos[$i]['view_page_url']}" title="{$videos[$i]['title']}">
                <strong class="title"> {$videos[$i]['title']} </strong>
            </a>
            {$models}
            <div class="wrap">
                {$is4k}
                <div class="rating positive "> {$rating}% </div>
                <div class="views">{$views}</div>
                {$isShemale}
            </div>
        </div>
    </div>
HTML;
    }

    $tpl .= <<<HTML
            </div>
        </div>
	</div>
	<a class="more-pagination" href="{$lang['urls']['videos_most_popular_period']['video_viewed_week']}">
		<span>{$lang['videos']['load_more']}</span>
	</a>
</div>
HTML;

    $ids = implode(',', $ids);

    $CrawlerDetect = new CrawlerDetect;

    if (!$CrawlerDetect->isCrawler()) {
        try {
            if (!$kvs_db->begin_transaction()) {
                return $tpl;
            }

            $kvs_db->query("select * from trending_video_stats where video_id in ({$ids}) FOR UPDATE");
            $kvs_db->query("update trending_video_stats set previews = previews + 1 where video_id in ({$ids})");

            $kvs_db->commit();
        }catch (\Exception $e) {
            $kvs_db->rollback();
        }
    }

    return $tpl;
}

function TrendingSavePreviews($html)
{
    global $config;

    $CrawlerDetect = new CrawlerDetect;

    if ($CrawlerDetect->isCrawler()) {
        return;
    }

    try {
        if (!preg_match_all('#preview/(\d+)\.mp4">#', $html, $m)) {
            return;
        }

        $ids = implode(',', array_map('abs', $m[1]));

        if ($ids == "") {
            return;
        }

        $sql = "select video_id from $config[tables_prefix]videos where video_id in ($ids)"; //  and post_date >= DATE_SUB(CURDATE(), INTERVAL 2 MONTH)

        $videos = mr2array_list(sql_pr($sql));

        if (count($videos) == 0) {
            return;
        }

        $videosFormat = array_map(function ($e) {
            return "($e, 1, 0)";
        }, $videos);

        $imp = implode(',', $videosFormat);


        $res = sql_pr("INSERT INTO trending_video_stats (video_id, previews, clicks) VALUES {$imp} ON DUPLICATE KEY UPDATE previews = previews + 1;");

    } catch (\Exception $e) {

    }
}

function TrendingSaveClick($videoId, $isFromIndex = false)
{
    global $config, $kvs_db;

    $CrawlerDetect = new CrawlerDetect;

    if ($CrawlerDetect->isCrawler()) {
        return;
    }

    $videoId = abs($videoId); // protection for sql injection

    $res = sql_pr("select 1 from trending_videos where video_id=?", $videoId);

    if ($isFromIndex && $res->num_rows == 0) {
        return;
    }

    try {
        if (!$kvs_db->begin_transaction()) {
            return;
        }

        $kvs_db->query("select * from trending_video_stats where video_id = {$videoId} FOR UPDATE", $videoId);
        $kvs_db->query("update trending_video_stats set clicks = clicks + 1 where video_id = {$videoId}");

        $kvs_db->commit();
    }catch (\Exception $e) {
        $kvs_db->rollback();
    }

    //sql_update("update trending_video_stats set clicks = clicks + 1 where video_id=?", $videoId);
}
