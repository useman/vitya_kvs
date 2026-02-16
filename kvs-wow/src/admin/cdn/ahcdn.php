<?php

if (isset($_SERVER['HTTP_CF_CONNECTING_IP']))
{
    $_SERVER['ORIG_REMOTE_ADDR'] = $_SERVER['REMOTE_ADDR'];
    $_SERVER['REMOTE_ADDR'] = $_SERVER['HTTP_CF_CONNECTING_IP'];
} elseif (isset($_SERVER['HTTP_X_FORWARDED_FOR']))
{
    $_SERVER['ORIG_REMOTE_ADDR'] = $_SERVER['REMOTE_ADDR'];
    $_SERVER['REMOTE_ADDR'] = $_SERVER['HTTP_X_FORWARDED_FOR'];
    if (strpos($_SERVER['REMOTE_ADDR'], ',') !== false)
    {
        $_SERVER['REMOTE_ADDR'] = trim(substr($_SERVER['REMOTE_ADDR'], 0, strpos($_SERVER['REMOTE_ADDR'], ',')));
    }
} elseif (isset($_SERVER['HTTP_X_REAL_IP']))
{
    $_SERVER['ORIG_REMOTE_ADDR'] = $_SERVER['REMOTE_ADDR'];
    $_SERVER['REMOTE_ADDR'] = $_SERVER['HTTP_X_REAL_IP'];
}

// Note on this API.
// This file when implementation is provided should be placed under /admin/cdn folder.
// All functions in this file should be prefixed with filename.
// For example if filename is ucdn.php, functions should be renamed to ucdn_get_file() and etc.

/**
 * Tests if API works correctly.
 *
 * @param $streaming_key   [String]   protection key entered in storage server configuration, example: abcdefg
 * @return null on success, error message / code on failure
 */

function ahcdn_test($streaming_key)
{
    // return success by default
    return null;
}

function getDirByFolderId($id)
    {
        return floor($id / 1000) * 1000 . "/" . $id . "/";
    }

function getVideoId($file_path)
{
    if (preg_match('#([0-9]+)/[0-9]+_#', $file_path, $m)) {
        return $m[1];
    }

    return false;
}

function getFileName($file_path)
{
    if (preg_match('#[0-9]+/[0-9]+(_[0-9]+[a-zA-Z]+\.[a-zA-Z0-9]+)#', $file_path, $m)) {
        return $m[1];
    }

    return false;
}

function getFileQuality($file_path)
{
    if (preg_match('#[0-9]+/[0-9]+_([0-9]+)#', $file_path, $m)) {
        return $m[1];
    }

    return false;
}

function getVideoData($videoId) {
    require '../include/setup_db.php';

    $pdo = new PDO('mysql:host=' . DB_HOST . ';port=3306;dbname=' . DB_DEVICE, DB_LOGIN, DB_PASS);

    $stm = $pdo->prepare("select video_id, file_formats, af_custom1, kvs_transfer_videos.old_video_id as `old_video_id`, ktvs_videos.`storage_video_id` from ktvs_videos left join kvs_transfer_videos on kvs_transfer_videos.new_video_id = ktvs_videos.video_id where video_id = :video_id and af_custom1 > 0 and af_custom1 < 20000");

    $stm->execute([
        "video_id" => $videoId
    ]);

    $rows = $stm->fetchAll();

    if (count($rows) == 0) {
        return false;
    }

    $video = $rows[0];

    if ($video['af_custom1'] == 15) {
        $video['af_custom1'] = 8003;
    }

    return $video;
}

function isTransferVideo($videoId) {
    require __DIR__ . '/../include/setup_db.php';


    $pdo = new PDO('mysql:host=' . DB_HOST . ';port=3306;dbname=' . DB_DEVICE, DB_LOGIN, DB_PASS);

    $stm = $pdo->prepare("SELECT * FROM `kvs_transfer_videos` where new_video_id = :video_id");

    $stm->execute([
        "video_id" => $videoId
    ]);

    $rows = $stm->fetchAll();

    if (count($rows) == 0) {
        return false;
    }

    return $rows[0];
}

function getStorgeByName($name) {
    require __DIR__ . '/../include/setup_db.php';


    $pdo = new PDO('mysql:host=' . DB_HOST . ';port=3306;dbname=' . DB_DEVICE, DB_LOGIN, DB_PASS);

    $stm = $pdo->prepare("SELECT * FROM `kvs_transfer_storages` where name = :name");

    $stm->execute([
        "name" => $name
    ]);

    $rows = $stm->fetchAll();

    if (count($rows) == 0) {
        return false;
    }

    return $rows[0];
}

function getVideoLink($videoData, $filePath) {
    require_once __DIR__ . '/../include/setup.php';
    $videoId = $videoData['video_id'];
    $videoIdOld = $videoData['old_video_id'];
    $storageVideoId = $videoData['storage_video_id'];

    if (abs($videoIdOld) != 0) {
        $videoId = $videoIdOld;
    }

    if ($storageVideoId > 0) {
        $videoId = $storageVideoId;
    }

    $uFormat = 480;
    $dFormat = getFileQuality($filePath);
    $c = false;
    if ($dFormat) {
        $uFormat = $dFormat;
    }

    if (!$c) {
        $uFormat = $cFormats[count($cFormats)-1];
    }

    require __DIR__ . '/../include/mobiledetect/Detect.php';

    $detect = new Detect;

    if( $detect->isMobile() && !$detect->isTablet() ){
        $format = "_480m.mp4";
    }else{
        $format = "_720m.mp4";
    }

    $cv = '4ff78882e2781d2237a5f9764879c962';
    $ahv = '54614616161561590486931453655879';

    $fileTrim = getDirByFolderId($videoId) . $videoId . $format;
    $serverGroup = $videoData['af_custom1'];
    $hash = md5('4ff78882e2781d2237a5f9764879c962'.$fileTrim);
    $newHash = getNewHash($hash, $cv);
    $hash = $hash . $newHash;
    return $config['project_url'] . "/get_file/{$serverGroup}/{$hash}/{$fileTrim}/?cparam=".time();
}

function getNewHash($hash, $cv) {
    $check_ip = $_SERVER["REMOTE_ADDR"];    
    return substr(md5($hash.$cv.$check_ip),0,10);
}

function getLinkForTransferVideo()  {

}

/**
 * Returns video file URL with all parameters configured.
 *
 * @param $file_path       [String]    relative file path, example: 2000/2122/2122.flv
 * @param $file_url        [String]    full file URL, example: http://cdn.domain.com/contents/videos/2000/2122/2122.flv
 * @param $start_str       [String]    video streaming offset value with parameter name, can be null, example: start=123
 * @param $limit           [Integer]   download speed limit in kilobits per second (0 means no limit), example: 100
 * @param $streaming_key   [String]    protection key entered in storage server configuration, example: abcdefg
 * @return video file URL
 */
function ahcdn_get_video($file_path,$file_url,$start_str,$limit,$streaming_key) {
    require 'ahcdn_config.php';
    
    $videoId = getVideoId($file_path);

    // if ($videoId) {
        
    //     $videoData = getVideoData($videoId);
    
    //     if ($videoData) {
    //         return getVideoLink($videoData, $file_path);
    //     }
    // }


    $transfer = isTransferVideo($videoId);
    if ($transfer !== false) {
        $videoIdOld = $transfer['old_video_id'];
        
        if ($transfer['storage_video_id'] != 0) {
            $videoIdOld = $transfer['storage_video_id'];
        }
        
        $fromStorageName = $transfer['from_storage'];
        $storageData = getStorgeByName($fromStorageName);
        $dFormat = getFileQuality($file_path);
    
        $file_path = '/videos/' . getDirByFolderId($videoIdOld) . $videoIdOld . '_' . $dFormat . 'm.mp4';
        $file_url = 'http://' . $storageData['video_cdn'] . $file_path;
        

        // file_put_contents('/var/www2/kvs-sites/kvs-fpv/src/admin/cdn/stats.txt', $dFormat . PHP_EOL, FILE_APPEND);
        // file_put_contents('/var/www2/kvs-sites/kvs-fpv/src/admin/cdn/stats_views.txt', $videoId . PHP_EOL, FILE_APPEND);
    }
    

    if (isset($_SERVER['SERVER_NAME'])) { 
      if (isset( $do_no_redirect[ $_SERVER['SERVER_NAME'] ])) {
	if ($start_str<>'') {
          return "$file_url?$start_str";
	}
	return $file_url;
      }
    }
    
    $time = time() + (isset($expire) && $expire ? $expire : 3600);          # key will expire in 1 hour
    
    $url = ',end=' . $time;
    if (isset($ip_limit) && $ip_limit) {
        if ($ip_limit < 1) { $ip_limit = 1; };
        if ($ip_limit > 5) { $ip_limit = 5; };
	    $url .= ',limit='.$ip_limit;
    };
    if (isset($lock_ip) && $lock_ip) {
        $url .= ',ip=' . ahcdn_get_ip();
    }
    if (isset($ip_limit) && $ip_limit) {
      $url .= '/data=' . ahcdn_generate_random_string();
    }



    $CC = $_SERVER['HTTP_CF_IPCOUNTRY']; 
    if ( isset($geo_specific[$CC]['bitrate']) ) {
        $bitrate = $geo_specific[$CC]['bitrate'];
    }
    if ( isset($geo_specific[$CC]['buffer'])) {
        $buffer = $geo_specific[$CC]['buffer'];
    }
    if ( isset($geo_specific[$CC]['initial_buffer'])) {
        $initial_buffer = $geo_specific[$CC]['initial_buffer'];
    }

    if (isset($bitrate)) {
        $url .= '/speed=' . $bitrate;
    }
    if (isset($buffer)) {
        $url .= '/buffer=' . $buffer;
    }
    if (isset($initial_buffer)) {
        $url .= '/initial_buffer=' . $initial_buffer;
    }

    ### check download ###
    if (isset($_GET['download'])) {
        $is_download = trim($_GET['download']);
	if ($is_download == 'true') {
		$url .= '/download2=';
	};
    }
    if (isset($_GET['download_filename'])) {
        $download_filename = trim($_GET['download_filename']);
	$url .= $download_filename;
    }
    

    if (isset($post_re) and ! empty($post_re)) {
        $file_path = preg_replace($post_re[0], $post_re[1], $file_path);
    }

    if ($hls) {
        $url .= '/media=hls';
    }
    
    $url .= '/'.ltrim($file_path,'/');

    if ($_SERVER['HTTP_CF_IPCOUNTRY'] == "IN") { // || ahcdn_get_ip() == "49.12.187.7"
        $url = str_replace("_2160m.mp4", "_720m.mp4", $url);
    }

    $key = substr(base64_encode(md5("$secret$url", true)), 0, 22);
    $key = str_replace('/', '-', $key);

    if ( preg_match('/^http/', $domain) ) {
        $fullurl = $domain . '/key=' . $key  . $url;
    } else {
        $fullurl = 'http://' . $domain . '/key=' . $key . $url;
    }

    if ($start_str <> '') {
       $fullurl .= '?' . $start_str;
    }
    ahcdn_log("$CC : $fullurl \n");
    return $fullurl;
}

/**
 * Returns image / zip file URL with all parameters configured.
 *
 * @param $file_path       [String]   relative file path, example: main/800x600/2000/2122/10982.jpg
 * @param $file_url        [String]   full file URL, example: http://cdn.domain.com/contents/albums/main/800x600/2000/2122/10982.jpg
 * @param $streaming_key   [String]   protection key entered in storage server configuration, example: abcdefg
 * @return image / zip file URL
 */

function ahcdn_get_image($file_path,$file_url,$streaming_key)
{
    // example is to return URL without any parameters
    return $file_url;
}


/**
* Invalidates the given folders or files on CDN.
* Files are always provided as exact list of all affected files. Folders are provided in some cases where all files
* in specific folders should be invalidated.
*
* Folders and files contain paths relative to the given $server_url.
*
* @param $server_url [String] CDN URL configured in storage server, example: http://cdn.domain.com/contents/videos
* @param $folders [Array of String] list of related folder paths, which should be invalidated, can be null, example: array("2000/2122", "2000/2123")
* @param $files [Array of String] list of related file paths, which should be invalidated, example: array("2000/2122/2122.flv", "2000/2122/2122.mp4", "2000/2123/2123.flv", "2000/2123/2123.mp4")
* @param $operation [String] indicates operation on the above files, one if the following: "add", "change", "delete", "multiple"
* (multiple means that KVS cannot exactly tell operation, part of files may be updated and part deleted and etc.)
*/
function ahcdn_invalidate_resources($server_url,$folders,$files,$operation) 
{

    require 'ahcdn_config.php';
    
    if (!isset($api_user) || empty($api_user) || !isset($api_password) || empty($api_password)) {
                $error = "No API auth data in config!";
                return $error;
        }

    if (empty($files) and empty($folders)) {
                $error = "Nothing to do!";
                return $error;
        }

        if (empty($folders)) {
                $folders = array();
        } else {
                if (is_string($folders)) {
                        $folders = array($folders);
                }
        }

        if (empty($files)) {
                $files = array();
        } else {
                if (is_string($files)) {
                        $files = array($files);
                }
        }

        $real_folders = array();
        $real_files = array();

        foreach($folders as $folder) {
                $folder = trim($folder, '/');
                $real_folders[] = $folder;#$server_url.$folder.'/*';
        }

        foreach($files as $file) {
		$file = ltrim($file, '/');
		if (isset($post_re) and ! empty($post_re)) {
			$file = preg_replace($post_re[0], $post_re[1], $file);
		}
		if (isset($prefix) and ! empty($prefix)) {
			$real_files[] = $prefix . $file;			
		} else {
                	$real_files[] = $file;
		}
	}

	$names = implode("\n", $real_files);
	if (isset($operation)and($operation == 'delete')) {
		$names = implode("\n", $real_files);
		$idata = array('names' => $names);
		$post_data = http_build_query($idata);
		$r = array();
		$r = ahcdn_api_call($api_user, $api_password, 'cp.ahcdn.com/api2/file/delete', $post_data);
		ahcdn_log("DELETE operation on invalidate_resources  : files = '$names' :: code = ".$r['response_code']." :: response = ".$r['response_text']."\n");
		if ($r['response_code'] == 200) {
			return true;
		}
		return false;
	} elseif ( isset($operation)and( $operation == 'change' or $operation == 'add' or $operation == 'multiple')) {
		// Can not add/change files without their sizes
		ahcdn_log("ADD/CHANGE/MULTIPLE operation on invalidate_resources : operation = '$operation' :: files = '$names'\n" );
	} else {
		$names = implode("\n", $real_files);
		$idata = array('names' => $names);
		$post_data = http_build_query($idata);
		ahcdn_log("unknown operation on invalidate_resources, treating as delete on old KVS : operation = '$operation' :: files = '$names'\n" );
		$r = array();
		$r = ahcdn_api_call($api_user, $api_password, 'cp.ahcdn.com/api2/file/delete', $post_data);
		ahcdn_log("DELETE operation on invalidate_resources  : files = '$names' :: code = ".$r['response_code']." :: response = ".$r['response_text']."\n");
		if ($r['response_code'] == 200) {
			return true;
		}
		return false;
	}
}

function ahcdn_api_call($api_user, $api_password, $api_url, $post_data) {
	if (!function_exists('curl_init'))
	{
		$response = 'No PHP-CURL found. '.
			'See http://php.net/manual/en/curl.installation.php';
		return false;
	}
	$ch = curl_init();
	curl_setopt_array($ch,
		array(
			CURLOPT_URL => 'https://'.$api_user.':'.$api_password.'@'.$api_url.'?'.$post_data,
			CURLOPT_PORT => 443,
			CURLOPT_SSL_VERIFYPEER => 0,
			CURLOPT_HEADER => 0,
			CURLOPT_RETURNTRANSFER => true,
			CURLOPT_FORBID_REUSE => 1,      // no caching
			CURLOPT_FRESH_CONNECT => 1,     // no caching  
			CURLOPT_CUSTOMREQUEST => 'POST',
		)
	);
	$response_text = curl_exec($ch);
	$response_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
	curl_close($ch);
	$r = array();
	$r['response_code'] = $response_code;
	$r['response_text'] = $response_text;
	return $r;
}

function ahcdn_log($string) {
	require 'ahcdn_config.php';
	if (isset($log_file)) {
		if (file_exists($log_file)) {
			$h = fopen($log_file, "a");
			fwrite($h, date(DATE_RFC2822) . " : " . $string);
			fclose($h);
		}
	}

}

function ahcdn_get_ip() {
    // if(getenv("REMOTE_ADDR")) {
    //     return getenv("REMOTE_ADDR");
    // } elseif (getenv("HTTP_CLIENT_IP")) {
    //     return getenv("HTTP_CLIENT_IP");
    // }
    return $_SERVER['REMOTE_ADDR'];
}

function ahcdn_generate_random_string() {
	$characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
	$charactersLength = strlen($characters);
	$randomString = '';
	for ($i = 0; $i < 6; $i++) {
		$randomString .= $characters[rand(0, $charactersLength - 1)];
	}
	return $randomString;
}
?>
