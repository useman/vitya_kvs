<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/
require_once 'admin/include/setup.php';
require_once 'admin/include/functions_base.php';
require_once 'admin/include/functions.php';
require_once 'langs/default.php';

require_once($config['project_path'] . '/../related/test.php');
require_once($config['project_path'] . '/../related/dmca.php');

$currentVideoId = isset($_GET['id']) ? intval($_GET['id']) : 0;
$count = isset($_GET['count']) ? intval($_GET['count']) : 12;
$offset = isset($_GET['offset']) ? intval($_GET['offset']) : 0;

//getRelatedVideosPrepared($currentVideoId, $count, $offset);
$related = getRelatedVideosPrepared($currentVideoId, $count, $offset, $_SERVER["HTTP_REFERER"] ?? false);
$relatedTmp = getRelatedVideosTmp($related, true);

replaceDmcaLink($relatedTmp);
echo $relatedTmp;
