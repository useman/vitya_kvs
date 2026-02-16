<?php
/* Developed by Kernel Team.
   http://kernel-team.com

   All php code within this file will be executed before every website page is initialized.
*/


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
$hasVideo = ($page_id == 'view_video' || $page_id == 'view_video_test');
$isIndex = $page_id == 'index';
/* Определение схемы */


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

// require_once "/var/www2/kvs-sites/advertisement/AdManager.php";

// if(isset($_SESSION['DEBUG_MODAL']) && $_SESSION['DEBUG_MODAL']) {
//     \AdManager\AdManager::$debugModal = true;
// }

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


?>