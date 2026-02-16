<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/

/* DO NOT EDIT */

require_once 'setup.php';
require_once 'functions_base.php';

if ($_SERVER['DOCUMENT_ROOT'] != '')
{
	// under web
	start_session();
	if ($_SESSION['userdata']['user_id'] < 1)
	{
		http_response_code(403);
		die('Access denied');
	}
	header('Content-Type: text/plain; charset=utf8');
}

if (!is_file("$config[project_path]/admin/data/system/cron_custom.lock"))
{
	file_put_contents("$config[project_path]/admin/data/system/cron_custom.lock", "1", LOCK_EX);
}

$lock = fopen("$config[project_path]/admin/data/system/cron_custom.lock", "r+");
if (!flock($lock, LOCK_EX | LOCK_NB))
{
	die('Already locked');
}

$start_time = time();

ini_set('display_errors', 1);

$options = get_options();

$memory_limit = $options['LIMIT_MEMORY'];
if ($memory_limit == 0)
{
	$memory_limit = 512;
}
ini_set('memory_limit', "{$memory_limit}M");

log_output('INFO  Custom cron started');
log_output('INFO  Memory limit: ' . ini_get('memory_limit'));
log_output('');

$process_info = mr2array_single(sql_pr("select * from $config[tables_prefix_multi]admin_processes where pid='cron_custom'"));
$process_info['status_data'] = @unserialize($process_info['status_data']) ?: [];

/* EDIT FROM HERE =================================================================================================== */

// $cron_lang = 'false';
// require_once "$config[project_path]/1xlsx_lang.php";

// $data=mr2array(sql("select * from ktvs_categories"));
// foreach ($data as $k=>$v)
// {
// 	$category_id = $v['category_id'];
// 	$title_id = $v['title_id'];
// 	$dir_id = $v['dir_id'];

// 	sql_pr("update ktvs_categories set title_bi=?, dir_bi=? where category_id=?", $title_id, $dir_id, $category_id);
// } 

/* DO NOT EDIT ====================================================================================================== */

sql_update("update $config[tables_prefix_multi]admin_processes set last_exec_date=?, last_exec_duration=?, status_data=? where pid='cron_custom'", date('Y-m-d H:i:s', $start_time), time() - $start_time, serialize($process_info['status_data']));

log_output('');
log_output('INFO  Finished');

flock($lock, LOCK_UN);
fclose($lock);

function log_output($message)
{
	if ($message == '')
	{
		echo "\n";
	} else
	{
		echo date('[Y-m-d H:i:s] ') . $message . "\n";
	}
}