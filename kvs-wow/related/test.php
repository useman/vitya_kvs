<?php

require_once __DIR__ . '/vendor/autoload.php';

use Jaybizzle\CrawlerDetect\CrawlerDetect;

/**
 * @return PDO
 */
function connectToMysqlPdo()
{
    $config = require __DIR__ . '/config.php';

    $dsn = 'mysql:host=' . $config['hostname'] . ';dbname=' . $config['database'] . ';charset=utf8mb4';

    $pdo = new PDO($dsn, $config['username'], $config['password']);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    return $pdo;
}

function kvs_smarty_modifier_traffic_format($number)
{
    global $lang;

    if ($number < 1000)
    {
        return "" . intval($number);
    }

    if ($number < 1000000)
    {
        $number /= 1000;
        return number_format($number, $number < 10 ? 1 : 0) . ($lang['traffic_format']['thousands'] ?? 'K');
    }

    $number /= 1000000;
    return number_format($number, $number < 10 ? 1 : 0) . ($lang['traffic_format']['millions'] ?? 'M');
}

/**
 * @param RelatedVideo[] $videos
 * @return string
 */
function getRelatedVideosTmp($videos, $onlyVideos = false) {
    GLOBAL $config, $lang;

    $tmp = $onlyVideos ? '' : '<div class="box">
	<div class="list-videos">
		<div class="margin-fix" id="list_videos_related_videos_items">';

    foreach($videos as $video) {

        if (!$video->data['video_id']) {
            continue;
        }
        $imgPath = "https://img.{$config['project_name']}/{$video->data['dir_path']}/{$video->data['video_id']}/medium@2x/1.jpg";
        $previewPath = "https://cast.{$config['project_name']}/preview/{$video->data['video_id']}.mp4";
        $models = '';
        $isHd = $video->data['is_hd'] ? '<span class="is-hd">HD</span>' : '';
        $duration = $video->data['duration_array']['minutes'] > 19 ? $lang['videos']['list_label_full'] . ' ' . $video->data['duration_array']['text'] : $video->data['duration_array']['text'];
        $views = kvs_smarty_modifier_traffic_format($video->data['video_viewed']);
        $rating = $video->data['rating']/5*100;
        if (count($video->data['models']) > 0) {
            $models = '<div class="models">';
            foreach($video->data['models'] as $model) {
                $models .= <<<HTML
                <a class="models__item" href="{$model['view_page_url']}" class="thumb_model">
                    {$model['title']}
                </a>
HTML;
            }
            $models .= '</div>';
        }
        $is4k = "";

        if ($video->data['is_4k']) {
            $is4k = <<<HTML
			<div class="k4">
				<span class="icon">
					<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
						<path d="M20 16l-3-4 3-4h-2.313l-2.375 3v-3h-2v8h2v-3l2.375 3h2.313zM12 14v-2h-1.313v-4h-2v4h-2v-4h-2v6h4v2h2v-2h1.313zM21.312 0q1.062 0 1.875 0.813t0.813 1.875v18.625q0 1.062-0.813 1.875t-1.875 0.813h-18.625q-1.062 0-1.875-0.813t-0.813-1.875v-18.625q0-1.062 0.813-1.875t1.875-0.813h18.625z"></path>
					</svg>
				</span>
			</div>
HTML;
        }

        $isShemale = "";

        if ($video->data['is_shemale']) {
            $isShemale = <<<HTML
<div class="shemale">
    <svg class="icon icon-shemale"><use xlink:href="#icon-shemale"></use></svg>
</div>
HTML;

        }

        $tmp .= <<<HTML
    <div class="item">
        <a href="{$video->data['view_page_url']}" target="_blank"  title="{$video->data['title']}" class="thumb_img">
            <div class="img thumb__img" data-preview="{$previewPath}">
                <img loading="lazy" class="thumb lazyload" src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-src="{$imgPath}" alt="{$video->data['title']}" width="0" height="0">
                <!-- <img loading="lazy" class="thumb lazyloaded" src="{$imgPath}" data-src="{$imgPath}" alt="{$video->data['title']}" width="0" height="0" style="display: block;"> -->
                {$isHd}
                <span class="duration"> {$duration} </span>
            </div>
        </a>
        <div class="item-info">
            <a href="{$video->data['view_page_url']}" title="{$video->data['title']}" class="thumb_title">
                <strong class="title"> {$video->data['title']} </strong>
            </a>
            {$models}
            <div class="wrap">
                {$is4k}
                <div class="rating positive "> {$rating }% </div>
                <div class="views">{$views}</div>
                {$isShemale}
            </div>
        </div>
    </div>
HTML;
    }
    $tmp .= $onlyVideos ? '' : '</div></div></div>';
    return $tmp;
}

function getDirByFolderId($id)
{
    return floor($id / 1000) * 1000 . "/" . $id . "/";
}

function var_dump_html($variable) {
    ob_start(); // Начинаем буферизацию вывода
    var_dump($variable); // Выполняем var_dump
    $output = ob_get_clean(); // Получаем содержимое буфера и очищаем его

    // Форматируем результат для HTML
    $output = htmlspecialchars($output);
    $output = str_replace(' ', '&nbsp;', $output);
    $output = nl2br($output);

    // Выводим отформатированный результат
    echo '<pre>' . $output . '</pre>';
}

function renderHtmlTable($data) {
    if (empty($data) || !is_array($data)) {
        echo 'No data to display.';
        return;
    }

    echo '<style>
    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 8px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #f2f2f2;
    }

    tr:hover {
        background-color: #f5f5f5;
    }
</style>';
    echo '<table>';
    echo '<thead>';
    echo '<tr>';
    echo '<th>Score</th>';
    echo '<th>CTR</th>';
    echo '<th>Video ID</th>';
    echo '<th>Related ID</th>';
    echo '<th>Views</th>';
    echo '<th>Clicks</th>';
    echo '</tr>';
    echo '</thead>';
    echo '<tbody>';

    foreach ($data as $item) {
        echo '<tr>';
        echo '<td>' . $item->score . '</td>';
        echo '<td>' . $item->ctr . '</td>';
        echo '<td>' . $item->video_id . '</td>';
        echo '<td>' . $item->related_id . '</td>';
        echo '<td>' . $item->views . '</td>';
        echo '<td>' . $item->clicks . '</td>';
        echo '</tr>';
    }

    echo '</tbody>';
    echo '</table>';
}

function new_kvs_durationToHumanString($duration)
{
    $hours=0;
    if ($duration>=3600)
    {
        $hours=floor($duration/3600);
        $sec=$duration-$hours*3600;
    } else {
        $sec=$duration;
    }
    if ($sec>=60)
    {
        $min=floor($sec/60);
        $sec=$duration-($hours*3600)-($min*60);
    } else {
        $min=0;
    }
    if ($sec<10) {$sec="0$sec";}
    if ($hours>0)
    {
        if ($min<10) {$min="0$min";}
        $duration="$hours:$min:$sec";
    } else {
        $duration="$min:$sec";
    }
    return $duration;
}

function new_kvs_get_duration_splitted($duration)
{
    $res=array();
    $res['minutes']=ceil($duration/60);
    $res['seconds']=ceil($duration-($res['minutes']*60));

    if ($res['seconds']<0)
    {
        $res['minutes']=$res['minutes']-1;
        $res['seconds']=$res['seconds']+60;
    }

    if ($res['minutes']<1) {$res['minutes']=0;}
    if ($res['seconds']<1) {$res['seconds']=0;}
    if ($res['seconds']<10) {$res['seconds']="0".$res['seconds'];}

    $res['text']=new_kvs_durationToHumanString($duration);
    return $res;
}

function new_kvs_get_dir_by_id($id)
{
    return floor($id / 1000) * 1000;
}

function new_kvs_sizeToHumanString($size,$dim=0)
{
    $arr = array("B", "Kb", "Mb", "Gb", "Tb","Pb");
    $i=0;
    while (($size/1024)>1)
    {
        $size/=1024;
        $i++;
    }
    return round($size,$dim)." ".$arr[$i];
}

function new_kvs_get_video_formats($video_id,$formats_data,$server_group_id=0)
{
    global $config;

    $result=array();
    $dir_path=new_kvs_get_dir_by_id($video_id);

    $temp=explode('||',$formats_data);
    foreach ($temp as $temp_format)
    {
        if (strlen($temp_format)>0)
        {
            $temp_format=explode('|',$temp_format);
            $format_item=array();
            $format_item['postfix']=$temp_format[0];
            $format_item['dimensions']=explode("x",$temp_format[1]);
            $format_item['duration']=$temp_format[2];
            $format_item['duration_string']=new_kvs_durationToHumanString($temp_format[2]);
            $format_item['duration_array']=new_kvs_get_duration_splitted($temp_format[2]);
            $format_item['file_size']=$temp_format[3];
            $format_item['file_size_string']=new_kvs_sizeToHumanString($temp_format[3],2);
            $format_item['timeline_screen_amount']=intval($temp_format[4]);
            $format_item['timeline_screen_interval']=intval($temp_format[5]);
            $format_item['timeline_cuepoints']=intval($temp_format[6]);
            $format_item['preroll_duration']=intval($temp_format[7]);
            $format_item['postroll_duration']=intval($temp_format[8]);

            $file_path="$dir_path/$video_id/$video_id{$temp_format[0]}";
            $hash=md5($config['cv'].$file_path);
            $format_item['file_name']="$video_id{$temp_format[0]}";
            $format_item['file_path']="$hash/$file_path";
            if ($server_group_id>0)
            {
                $format_item['file_url']="$config[project_url]/get_file/$server_group_id/$hash/$file_path/";
                if ($config['omit_slash_video_files'] == 'true')
                {
                    $format_item['file_url'] = rtrim($format_item['file_url'], '/');
                }
            }

            $result[$temp_format[0]]=$format_item;
        }
    }
    return $result;
}

function getRelatedVideosSQL($ids) {
    GLOBAL $config;

    return "SELECT 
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
    (ktvs_videos.rating/ktvs_videos.rating_amount) as rating, 
    ktvs_videos.rating_amount, 
    (SELECT count(*) FROM `ktvs_categories_videos` WHERE ktvs_categories_videos.category_id = 41 and ktvs_categories_videos.video_id = ktvs_videos.video_id) as is_4k,
    (SELECT count(*) FROM `ktvs_categories_videos` WHERE ktvs_categories_videos.category_id = 166966 and ktvs_categories_videos.video_id = ktvs_videos.video_id) as is_shemale,
    GROUP_CONCAT(ktvs_models.title) as models,
    GROUP_CONCAT(ktvs_models.dir) as models_dirs,
    (SELECT title FROM `ktvs_content_sources` where ktvs_content_sources.content_source_id = ktvs_videos.content_source_id and ktvs_content_sources.status_id = 1) as source_title
    FROM ktvs_videos 
    left join ktvs_models_videos on ktvs_models_videos.video_id = ktvs_videos.video_id 
    left join ktvs_models on ktvs_models.model_id = ktvs_models_videos.model_id
    WHERE 
        ktvs_videos.video_id IN ($ids) and
        ktvs_videos.status_id = 1 and
        not exists(select 1 from shared_deleted_videos where shared_deleted_videos.video_id = ktvs_videos.video_id and shared_deleted_videos.domain = '$config[dmca_videos_domain]')
    group by ktvs_videos.video_id";
}

function prepareRelatedVideo($video) {
    global $config;

    $video['formats'] = new_kvs_get_video_formats($video['video_id'],$video['file_formats'],$video['server_group_id']);
    $video['rating'] = $video['rating'] == null ? 0 : $video['rating'];
    $video['view_page_url'] = $config['dmca_videos_hide_video_id'] ? "/videos/{$video['dir']}/":"/videos/{$video['video_id']}/{$video['dir']}/";
    $video['dir_path'] = floor($video['video_id'] / 1000) * 1000;
    $video['duration_array'] = new_kvs_get_duration_splitted( $video['duration']);
    if ($video['source_title']) {
        $video['title'] = '['. preg_replace('/\s+/', '', $video['source_title']) . '] - ' . $video['title'];

    }

    $models = explode(',', $video['models']);
    $models_dirs = explode(',', $video['models_dirs']);
    $video['models'] = [];
    $models = !is_array($models) ? [] : $models;
    for($j = 0; $j < count($models); $j++) {
        if (strlen($models[$j]) < 1) {
            continue;
        }

        $video['models'][] = [
            'title' => $models[$j],
            'view_page_url' => "/models/{$models_dirs[$j]}/",
        ];
    }

    unset($video['models_dirs']);

    return $video;
}

/**
 * @param int $videoId
 * @return RelatedVideo[]
 */
function getRelatedVideos($videoId, $count = 12, $offset = 0) {

    GLOBAL $config;

    $relatedVideos = [];

    if (isset($_GET['de4434grggg'])) {
        $relatedVideos = apiGetRelatedVideos($videoId, 48, 0, true);
        //var_dump($relatedVideos);
        try{
            renderHtmlTable($relatedVideos);
        }catch(\Exception $e) {
            var_dump($e);
        }

        exit;
    }else{
        $CrawlerDetect = new CrawlerDetect;
        $relatedVideos = apiGetRelatedVideos($videoId, $count, $offset, $CrawlerDetect->isCrawler());
    }


    if (count($relatedVideos) == 0) {
        return [];
    }

    $pdo = connectToMysqlPdo();
    $ids = [];

    foreach($relatedVideos as $video) {
        $ids[] = abs($video->related_id);
    }

    $ids = implode(',', $ids);

    $stmt = $pdo->prepare(getRelatedVideosSQL($ids));
    $stmt->execute();

    $videos = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $countAdd = count($relatedVideos) - count($videos);
    $trendVideos = [];

    // Какие-то видео были удалены
    if ($countAdd > 0) {
        $st = $pdo->prepare(getRelatedVideosSQL("SELECT video_id FROM `trending_videos` where video_id not in ($ids) order by sort_id ASC"));
        $st->execute();

        $vs = $st->fetchAll(PDO::FETCH_ASSOC);

        foreach ($vs as $v) {
            if ($countAdd == 0) {
                break;
            }
            $trendVideos[] = prepareRelatedVideo($v);
            $countAdd--;
        }
    }

    for($i = 0; $i < count($videos); $i++) {
        $videos[$i] = prepareRelatedVideo($videos[$i]);

        foreach($relatedVideos as $relatedVideo) {
            if ($relatedVideo->related_id != $videos[$i]['video_id']) {
                continue;
            }
            $relatedVideo->data = $videos[$i];
        }
    }

    if (count($trendVideos) > 0) {
        foreach ($trendVideos as $trendVideo) {
            $relatedVideo = new RelatedVideo();
            $relatedVideo->data = $trendVideo;
            $relatedVideos[] = $relatedVideo;
        }
    }

    return $relatedVideos;
}

function getRelatedVideosPrepared($videoId, $count = 12, $offset = 0, $forceLang = false) {
    GLOBAL $config;

    $memcache = new Memcached();
    $memcache->addServer($config['memcache_server'], $config['memcache_port']);

    $relatedVideos = apiGetRelatedVideos($videoId, 48, 0, true);

    $pdo = connectToMysqlPdo();

    if (count($relatedVideos) == 0) {
        return [];
    }

    $ids = [];
    $preparedVideos = [];

    foreach($relatedVideos as $video) {
        $videoId = abs($video->related_id);

        $cacheKey = "related_video_{$config['dmca_videos_domain']}_{$videoId}";
        $cachedResult = $memcache->get($cacheKey);

        if ($cachedResult !== false) {
            $preparedVideos[$videoId] = $cachedResult;
            continue;
        }

        $ids[] = abs($video->related_id);
    }

    if (count($ids) > 0) {
        $idsStr = implode(',', $ids);
        $stmt = $pdo->prepare(getRelatedVideosSQL($idsStr));
        $stmt->execute();

        $videos = $stmt->fetchAll(PDO::FETCH_ASSOC);

        foreach ($videos as $video) {
            $preparedVideo = prepareRelatedVideo($video);
            $preparedVideos[$preparedVideo['video_id']] = $preparedVideo;

            $cacheKey = "related_video_{$config['dmca_videos_domain']}_{$preparedVideo['video_id']}";

            $memcache->set($cacheKey, $preparedVideo,  86400);
        }

        foreach ($ids as $id) {
            if (isset($preparedVideos[$id])) {
                continue;
            }

            // Видео не нашли в базе, значит оно под дмса, либо удалено
            $cacheKey = "related_video_{$config['dmca_videos_domain']}_{$id}";
            $memcache->set($cacheKey, "DELETED",  86400);
        }
    }

    $countRelatedVideos = count($relatedVideos);

    for($i = 0; $i < $countRelatedVideos; $i++) {

        if (!isset($preparedVideos[$relatedVideos[$i]->related_id])) {
            unset($relatedVideos[$i]);
            continue;
        }

        if (is_string($preparedVideos[$relatedVideos[$i]->related_id])) {
            unset($relatedVideos[$i]);
            continue;
        }

        $relatedVideos[$i]->data = $preparedVideos[$relatedVideos[$i]->related_id];

        // $config['project_url']

        foreach($relatedVideos[$i]->data['models'] as $index=>$model) {

            $relatedVideos[$i]->data['models'][$index]['view_page_url'] = FixUrl($relatedVideos[$i]->data['models'][$index]['view_page_url'], $forceLang);
        }

        $relatedVideos[$i]->data["view_page_url"] = FixUrl($relatedVideos[$i]->data["view_page_url"], $forceLang);
    }

    if (count($relatedVideos) == 0) {
        return [];
    }

    $videoIds = [];

    /**
     * @var RelatedVideo[] $result
     */
    $result = array_slice(array_values($relatedVideos), $offset, $count);

    $CrawlerDetect = new CrawlerDetect;

    if (!$CrawlerDetect->isCrawler() && count($result) > 0) {
        foreach ($result as $item) {
            $videoIds[] = [
                "video_id" => $item->video_id,
                "related_id" => $item->related_id,
            ];
        }

        apiPostRelatedView($videoIds);
    }

    return $result;
}
// Нужна исправить кешированные без удаления кеша, потом сделать нормально нужно
function FixUrl($url, $forceLang = false) {
    global $config, $locales;

    $parsedRef = [];

    if ( $forceLang !== false) {
        $parsedRef = parse_url($_SERVER["HTTP_REFERER"] ?? "");
    }


    $parsed = parse_url($url);

    $refLang = false;
    $defLang = false;
    foreach ($locales as $locale) {

        if ($forceLang !== false) {
            if (strpos($parsedRef["path"], "/$locale/") === 0) {
                $refLang = $locale;
            }
        }

        if (strpos($parsed["path"], "/$locale/") === 0) {
            $parsed["path"] = substr($parsed["path"], strlen("/$locale"));
            $defLang = true;
        }
    }

    if ($refLang !== false) {
        return $config['project_url'] . "/$refLang" . $parsed["path"];
    }

    return $config['project_url'] . $parsed["path"];
}


class RelatedVideo {
    public $score;
    public $ctr;
    public $video_id;
    public $related_id;
    public $views;
    public $clicks;
    public $data;
}

function apiPostRelatedView($videoIds) {
    try {
        $config = require __DIR__ . '/config.php';
        $options = [
            'http' => [
                'header'  => "Content-type: application/json\r\n",
                'method'  => 'POST',
                'content' => json_encode([
                    "video_ids" => $videoIds
                ]),
            ],
        ];

        $context = stream_context_create($options);
        $result = file_get_contents("http://127.0.0.1:{$config['related_port']}/related_view", false, $context);

        if ($result !== "ok") {
            return false;
        }

        return true;
    }catch (\Exception $e) {
        return false;
    }
}

/**
 * @param int $videoId
 * @return RelatedVideo[]
 */
function apiGetRelatedVideos($videoId, $count = 12, $offset = 0, $isCrawler = false) {
    try {
        $boolStr = $isCrawler ? "true":"false";
        $config = require __DIR__ . '/config.php';
        $data = file_get_contents("http://127.0.0.1:{$config['related_port']}/related?id=$videoId&count=$count&offset=$offset&is_crawler=$boolStr");

        // from json
        $data = json_decode($data);

        return $data;
    }catch(Exception $e) {
        return [];
    }
}

/**
 * @param int $videoId -- Видео ид прошлой страницы
 * @param int $relatedId -- На какое видео был клик из рекомендованных
 * @return bool
 */
function apiSetClick($videoId, $relatedId) {
    try {
        $config = require __DIR__ . '/config.php';
        file_get_contents("http://127.0.0.1:{$config['related_port']}/related_click?video_id=$videoId&related_id=$relatedId");
        return true;
    }catch(Exception $e) {
        return false;
    }
}