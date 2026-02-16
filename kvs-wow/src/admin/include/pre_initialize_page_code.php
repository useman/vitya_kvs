<?php
/* Developed by Kernel Team.
   http://kernel-team.com

   All php code within this file will be executed before every website page is initialized.
*/

$config['country']=$_SERVER['HTTP_CF_IPCOUNTRY'];

if (isset($_GET['ad_debug']) && isset($_GET['ad_debug_pass'])) {
   if ($_GET['ad_debug_pass'] === '8JENJWH2IU') {
       $_SESSION['DEBUG_MODAL'] = $_GET['ad_debug'] === 'true';
       echo $_GET['ad_debug'] === 'true' ? "Debug activated" : "Debug disabled";
       die();
   }
}

/*
   Начало сессии проверяем ad_scheme, если нет то проставляем ид партнера и начальную ссылку
   Если схема уже есть в сессии тогда сменяем сессию только в случае отличия ид партнера от ида в сессии (исключая партнер ид 0 тк это ссылка без параметра)

   В шаблоне можно использовать
   $partnerIdSession - текущий ид партнера в сессии
   $isNextPage       - следущая ли это страница после входа юзера
   $hasVideo         - имеется ли видео на странице
   $isIndex          - страница индекса или нет
*/

/* Определение схемы */
function GetUri() {
   return explode('?', $_SERVER['REQUEST_URI'])[0];
}

$partnerId = isset($_GET['sid']) ? $_GET['sid'] : 0;
$partnerId = isset($_GET['ts']) ? $_GET['ts'] : $partnerId;
$currentUri = GetUri();

if (!isset($_SESSION['ad_scheme'])) {
   $_SESSION['ad_scheme'] = [
       "partnerId" => $partnerId,
       "startUri" => $currentUri
   ];
}

$partnerIdSession = $_SESSION['ad_scheme']['partnerId'];

if (isset($_SESSION['ad_scheme']) && $partnerId != 0 && $partnerId != $partnerIdSession) {
   $_SESSION['ad_scheme']['partnerId'] = $partnerId;
   $_SESSION['ad_scheme']['startUri'] = $currentUri;
   $partnerIdSession = $partnerId;
}

$isNextPage = ($_SESSION['ad_scheme']['startUri'] == $currentUri) ? false:true;
//$hasVideo = $page_id == 'view_video';
$hasVideo = ($page_id == 'view_video' || $page_id == 'view_video_test' || preg_match('#view_video_test[0-9]+#', $page_id, $matchRes));
$isIndex = ($page_id == 'index' || preg_match('#index[0-9]+#', $page_id, $matchRes));
/* Определение схемы */



$current_url = strtok($_SERVER['REQUEST_URI'], '?');
if (substr($current_url, -1) !== '/' && strpos($current_url, '?') === false && $page_id!='sitemap' && $page_id!='view_video_test1' && $page_id!='view_video_test2' && strripos($page_id, 'view_video_test')) {
   $new_url = $current_url . '/';
   header('Location: ' . $new_url, true, 301);
   exit();
}

$arr = explode("/", $_SERVER['REQUEST_URI']);
$lang = substr($_SERVER['HTTP_ACCEPT_LANGUAGE'], 0, 2);
if (in_array($lang, $locales) && $_COOKIE['kt_rt_lang2']!='true222' && !in_array($arr[1], $locales)) {
   if ($config['locale']!=$lang && $lang!='en') {
      $vowels = array("/en/", "/ru/");
      $url = str_replace($vowels, "/", $_SERVER['REQUEST_URI']);
      $url = $config['project_url2'].'/'.$lang.'/'.$url;
      $search  = array('//', ':/');
      $replace = array('/', '://');
      $url = str_replace($search, $replace, $url);
      header("Location: $url");
      die();
   }
};

include_once("mobiledetect/Mobile_Detect.php");
$detect = new Mobile_Detect;

if( $detect->isMobile() && !$detect->isTablet() ){
	$config['device']="mobile";
}
else if( $detect->isTablet() ){
	$config['device']="tablet";
}
else {
	$config['device']="desktop";
} 

$config['gender_id1'] = $_GET['gender_id'];

if ($_GET['cs']!='') {
	$cs = mr2array_single(sql_pr("select content_source_group_id from $config[tables_prefix]content_sources where dir=?",$_GET['cs']));
   if ($cs['content_source_group_id']!=0) {
      $_REQUEST['group_id'] = $cs['content_source_group_id'];
   }
}

if ($config['device']=='mobile') {
	$_REQUEST['items_per_page'] = 16;
}

if ($_GET['type_sort']=='za') {
	$_REQUEST['sort_by'] = 'title desc';
}



// require_once __DIR__ . '/../../../../advertisement/AdManager.php';

// if(isset($_SESSION['DEBUG_MODAL']) && $_SESSION['DEBUG_MODAL']) {
//     \AdManager\AdManager::$debugModal = true;
// }

// $utm = \AdManager\CampaignUtmParser::parse();
// \AdManager\CampaignUtmParser::setCookie($utm);
// \AdManager\ProviderState::$subId1 = $utm[\AdManager\CampaignUtmParser::HOST_ID];
// \AdManager\ProviderState::$subId2 = $utm[\AdManager\CampaignUtmParser::CAMPAIGN_ID];

// \AdManager\ProviderState::$partnerId = intval($partnerIdSession);
// \AdManager\ProviderState::$isNextPage = $isNextPage;
// \AdManager\ProviderState::$hasVideo = $hasVideo;
// \AdManager\ProviderState::$isIndex = $isIndex;
// \AdManager\ProviderState::$isMobile = $config['device'] === 'desktop' ? false : true;

// if(isset($_GET['ad_debug']) && $_GET['ad_debug'] == '71IZI2IVC2') {
//     \AdManager\Dumper\Dumper::setDebug(true);
//     \AdManager\Dumper\Dumper::dumpProviderState();
//     \AdManager\Dumper\Dumper::debug('SESSION', $_SESSION);
// }

// $adManger = new AdManager\AdManager();