<?php

// Note on this API.
// This file when implementation is provided should be placed under /admin/cdn folder.
// All functions in this file should be prefixed with filename.
// For example if filename is ucdn.php, functions should be renamed to ucdn_get_file() and etc.

/**
 * Tests if API works correctly.
 *
 * @param $streaming_key  [String]  protection key entered in storage server configuration, example: abcdefg
 * @return null on success, error message / code on failure
 */
function privatehost_test($streaming_key) {
  // return success by default
  return null;
}

/**
 * Returns video file URL with all parameters configured.
 *
 * @param $file_path    [String]  relative file path, example: /2000/2122/2122.flv
 * @param $file_url    [String]  full file URL, example: http://cdn.domain.com/contents/videos/2000/2122/2122.flv
 * @param $start_str    [String]  video streaming offset value with parameter name, can be null, example: start=123
 * @param $limit      [Integer]  download speed limit in kilobits per second (0 means no limit), example: 100
 * @param $streaming_key  [String]  protection key entered in storage server configuration, example: abcdefg
 * @return video file URL [String]  example: https://cdn.privatehost.com/videos1/1000/1540/1540_1440p.mp4?&lr=660&c=1_1&exp_time=1588238257&file_host=nvms1.site.com&sign=113f2877ab02c438eb8f6772e0aadde9
 */
function privatehost_get_video($file_path, $file_url, $start_str, $limit, $streaming_key) {
  $secret = 'my_secret'; # you can get it from CDN support
  $expire = 7200; # time after link wasn't work in seconds
  $buffer = 5000; # sets buffer for video download
  $speed = (isset($limit) && $limit) ? "&lr=" . intval(intval($limit) * 15) : null;
  $buffer = (isset($buffer) && $buffer) ? "&lra=" . $buffer : null;
  $streaming_key = (isset($streaming_key) && $streaming_key) ? "&c=" . $streaming_key : null;
  //$ip = (privatehost_get_ip()) ? "&ip=" . privatehost_get_ip() : null;
  $ip = null;
  $time = time() + (isset($expire) && $expire ? $expire : 3600); # key will expire in 1 hour
  $time = "&exp_time=" . $time;
  $file_host = "&file_host=" . str_replace(['+', '/', '='], ['-', '_', ''], base64_encode(parse_url($file_url, PHP_URL_HOST)));
  $url = $file_path . "?" . $speed . $buffer . $streaming_key . $ip . $time . $file_host;
  $sign = "&sign=" . md5($secret . $url, false);
  $url = $url . $sign;
  $full_url = "https://cdn.privatehost.com" . $url;
  return $full_url;
}

/**
 * Returns image / zip file URL with all parameters configured.
 *
 * @param $file_path    [String]  relative file path, example: main/800x600/2000/2122/10982.jpg
 * @param $file_url    [String]  full file URL, example: http://cdn.domain.com/contents/albums/main/800x600/2000/2122/10982.jpg
 * @param $streaming_key  [String]  protection key entered in storage server configuration, example: abcdefg
 * @return image / zip file URL
 */
function privatehost_get_image($file_path, $file_url, $streaming_key) {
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
 * @param $server_url   [String]           CDN URL configured in storage server, example: http://cdn.domain.com/contents/videos
 * @param $folders      [Array of String]  list of related folder paths, which should be invalidated, can be null, example: array("2000/2122", "2000/2123")
 * @param $files        [Array of String]  list of related file paths, which should be invalidated, example: array("2000/2122/2122.flv", "2000/2122/2122.mp4", "2000/2123/2123.flv", "2000/2123/2123.mp4")
 * @param $operation    [String]           indicates operation on the above files, one if the following: "add", "change", "delete", "multiple"
 *                                         (multiple means that KVS cannot exactly tell operation, part of files may be updated and part deleted and etc.)
 */
function privatehost_invalidate_resources($server_url, $folders, $files, $operation) {
  // code invalidation logic here
}

function privatehost_get_ip() {
  if (getenv("REMOTE_ADDR")) {
    return getenv("REMOTE_ADDR");
  } elseif (getenv("HTTP_CLIENT_IP")) {
    return getenv("HTTP_CLIENT_IP");
  }
  return '';
}

function privatehost_api_call($api_user, $api_password, $api_url, $post_data) {
  return true;
}

function privatehost_log($string) {
  return true;
}

function privatehost_generate_random_string() {
  return true;
}
