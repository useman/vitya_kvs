<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/

require_once 'setup.php';
require_once 'functions_base.php';
require_once 'functions_admin.php';
require_once 'functions_servers.php';
require_once 'functions.php';
require_once 'database_tables.php';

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

if (!is_file("$config[project_path]/admin/data/system/cron_check_db.lock"))
{
	file_put_contents("$config[project_path]/admin/data/system/cron_check_db.lock", "1", LOCK_EX);
}

$lock = fopen("$config[project_path]/admin/data/system/cron_check_db.lock", "r+");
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

log_output('INFO  System check started');
log_output('INFO  Memory limit: ' . ini_get('memory_limit'));
log_output('');

$config['sql_safe_mode'] = 1;
foreach ($database_tables as $table)
{
	check_table_status($table);
}
unset($config['sql_safe_mode']);

@unlink("$config[project_path]/admin/data/engine/checks/mysql_corrupted.dat");
log_output('MySQL check done');

$has_versions = mr2number(sql_pr("select count(*) from $config[tables_prefix_multi]file_history")) > 0;

$path = "$config[project_path]/.htaccess";
check_path($path);

$pages = get_site_pages();
$pages[] = array("external_id" => "\$global");
foreach ($pages as $page)
{
	$path = "$config[project_path]/$page[external_id].php";
	check_path($path);
	if (is_dir("$config[project_path]/template/blocks/$page[external_id]"))
	{
		$block_templates = scandir("$config[project_path]/template/blocks/$page[external_id]");
		foreach ($block_templates as $block_template)
		{
			if (strpos($block_template, '.tpl') !== false)
			{
				$path = "$config[project_path]/template/blocks/$page[external_id]/$block_template";
				check_path($path);
			}
		}
	}
}

$templates = scandir("$config[project_path]/template");
foreach ($templates as $template)
{
	if (strpos($template, '.tpl') !== false)
	{
		$path = "$config[project_path]/template/$template";
		check_path($path);
	}
}

$ad_spots = get_site_spots();
foreach ($ad_spots as $ad_spot)
{
	$file = "$config[project_path]/admin/data/advertisements/spot_$ad_spot[external_id].dat";
	$path = "$config[project_path]/admin/data/advertisements/spot_$ad_spot[external_id].dat";
	check_advertising($ad_spot['template'], $path, filectime($file));
	foreach ($ad_spot['ads'] as $ad)
	{
		$path = "$config[project_path]/admin/data/advertisements/$ad[advertisement_id].dat";
		check_advertising($ad['code'], $path, filectime($file));
	}
}

if (is_dir("$config[project_path]/js"))
{
	$static_files = scandir("$config[project_path]/js");
	foreach ($static_files as $static_file)
	{
		if (strpos($static_file, '.js') !== false)
		{
			$path = "$config[project_path]/js/$static_file";
			check_path($path);
		}
	}
}

if (is_dir("$config[project_path]/styles"))
{
	$static_files = scandir("$config[project_path]/styles");
	foreach ($static_files as $static_file)
	{
		if (strpos($static_file, '.css') !== false)
		{
			$path = "$config[project_path]/styles/$static_file";
			check_path($path);
		}
	}
}

if (is_dir("$config[project_path]/css"))
{
	$static_files = scandir("$config[project_path]/css");
	foreach ($static_files as $static_file)
	{
		if (strpos($static_file, '.css') !== false)
		{
			$path = "$config[project_path]/css/$static_file";
			check_path($path);
		}
	}
}

if (is_dir("$config[project_path]/static"))
{
	$static_files = scandir("$config[project_path]/static");
	foreach ($static_files as $static_file)
	{
		if (strpos($static_file, '.js') !== false || strpos($static_file, '.css') !== false)
		{
			$path = "$config[project_path]/static/$static_file";
			check_path($path);
		}
	}

	if (is_dir("$config[project_path]/static/js"))
	{
		$static_files = scandir("$config[project_path]/static/js");
		foreach ($static_files as $static_file)
		{
			if (strpos($static_file, '.js') !== false)
			{
				$path = "$config[project_path]/static/js/$static_file";
				check_path($path);
			}
		}
	}

	if (is_dir("$config[project_path]/static/styles"))
	{
		$static_files = scandir("$config[project_path]/static/styles");
		foreach ($static_files as $static_file)
		{
			if (strpos($static_file, '.css') !== false)
			{
				$path = "$config[project_path]/static/styles/$static_file";
				check_path($path);
			}
		}
	}

	if (is_dir("$config[project_path]/static/css"))
	{
		$static_files = scandir("$config[project_path]/static/css");
		foreach ($static_files as $static_file)
		{
			if (strpos($static_file, '.css') !== false)
			{
				$path = "$config[project_path]/static/css/$static_file";
				check_path($path);
			}
		}
	}
}

$other_paths = [
		"$config[project_path]/admin/include/pre_initialize_page_code.php",
		"$config[project_path]/admin/include/pre_display_page_code.php",
		"$config[project_path]/admin/include/pre_process_page_code.php",
		"$config[project_path]/admin/include/pre_async_action_code.php",
		"$config[project_path]/admin/include/post_process_page_code.php",
		"$config[project_path]/admin/data/.htaccess",
		"$config[project_path]/admin/logs/.htaccess",
		"$config[project_path]/admin/plugins/.htaccess",
		"$config[project_path]/admin/smarty/.htaccess",
		"$config[project_path]/admin/stamp/.htaccess",
		"$config[project_path]/admin/template/.htaccess",
		"$config[project_path]/admin/tools/.htaccess",
		"$config[project_path]/blocks/.htaccess",
		"$config[project_path]/langs/default.php",
		"$config[project_path]/langs/.htaccess",
		"$config[project_path]/template/.htaccess",
		"$config[project_path]/tmp/.htaccess",
];
foreach ($other_paths as $other_path)
{
	check_path($other_path);
}

add_admin_notification('administration.file_changes.unexpected_changes', mr2number(sql_pr("select is_modified from $config[tables_prefix_multi]file_history where is_modified=1 limit 1")));

log_output('Theme files check done');

$vast_key_data = @unserialize(file_get_contents("$config[project_path]/admin/data/player/vast/key.dat"), ['allowed_classes' => false]) ?: [];
$new_vast_key_data = @json_decode(get_page('', "https://www.kernel-scripts.com/get_vast.php?domain=$config[project_licence_domain]&license_code=$config[player_license_code]", '', '', 1, 0, 5, ''), true);
if (is_array($new_vast_key_data) && $new_vast_key_data['domain'] == $config['project_licence_domain'])
{
	if (!$vast_key_data['primary_vast_key'] || $vast_key_data['domain'] != $new_vast_key_data['domain'])
	{
		mkdir_recursive("$config[project_path]/admin/data/player/vast");
		file_put_contents("$config[project_path]/admin/data/player/vast/key.dat", serialize($new_vast_key_data), LOCK_EX);
		file_put_contents("$config[project_path]/admin/data/player/version.dat", md5(serialize($new_vast_key_data)), LOCK_EX);
		file_put_contents("$config[project_path]/admin/data/player/embed/version.dat", md5(serialize($new_vast_key_data)), LOCK_EX);
		$vast_key_data = $new_vast_key_data;
		log_output("Player VAST key updated to: $new_vast_key_data[primary_vast_key]");
	} else
	{
		$vast_key_valid = intval(substr($vast_key_data['primary_vast_key'], 0, 10));
		$new_vast_key_valid = intval(substr($new_vast_key_data['primary_vast_key'], 0, 10));
		if ($new_vast_key_valid > $vast_key_valid || $new_vast_key_data['aliases_hash'] != $vast_key_data['aliases_hash'])
		{
			mkdir_recursive("$config[project_path]/admin/data/player/vast");
			file_put_contents("$config[project_path]/admin/data/player/vast/key.dat", serialize($new_vast_key_data), LOCK_EX);
			file_put_contents("$config[project_path]/admin/data/player/version.dat", md5(serialize($new_vast_key_data)), LOCK_EX);
			file_put_contents("$config[project_path]/admin/data/player/embed/version.dat", md5(serialize($new_vast_key_data)), LOCK_EX);
			$vast_key_data = $new_vast_key_data;
			log_output("Player VAST key updated to: $new_vast_key_data[primary_vast_key]");
		}
	}
}

$error_player_logging_count = 0;
$error_embed_logging_count = 0;
$has_player_vast_enabled = false;
$has_embed_vast_enabled = false;
$player_files = get_player_data_files();
foreach ($player_files as $player_file)
{
	$player_data = @unserialize(file_get_contents($player_file['file']), ['allowed_classes' => false]);
	if (isset($player_data))
	{
		if ($player_data['error_logging'] == 1)
		{
			if ($player_file['is_embed'] == 1)
			{
				$error_embed_logging_count++;
			} else
			{
				$error_player_logging_count++;
			}
		}
		if ($player_data['enable_pre_roll_vast'] == 1 || $player_data['enable_post_roll_vast'] == 1)
		{
			if ($player_file['is_embed'] == 1)
			{
				$has_embed_vast_enabled = true;
			} else
			{
				$has_player_vast_enabled = true;
			}
		}
	}
}
add_admin_notification('settings.player.debug', $error_player_logging_count);
add_admin_notification('settings.embed.debug', $error_embed_logging_count);

$is_vast_key_expiring = false;
$is_vast_key_expired = false;
if ($vast_key_data['primary_vast_key'])
{
	$vast_key_valid = intval(substr($vast_key_data['primary_vast_key'], 0, 10));
	if ($vast_key_valid > 0)
	{
		$vast_key_valid = intval(($vast_key_valid - time()) / 86400);
		if ($vast_key_valid > 0)
		{
			if ($vast_key_valid <= 3)
			{
				$is_vast_key_expiring = true;
			}
		} else
		{
			$is_vast_key_expired = true;
		}
	} else
	{
		$is_vast_key_expired = true;
	}
	add_admin_notification('settings.player.vast_expiring', $has_player_vast_enabled && $is_vast_key_expiring ? 1 : 0);
	add_admin_notification('settings.embed.vast_expiring', $has_embed_vast_enabled && $is_vast_key_expiring ? 1 : 0);
	add_admin_notification('settings.player.vast_expired', $has_player_vast_enabled && $is_vast_key_expired ? 1 : 0);
	add_admin_notification('settings.embed.vast_expired', $has_embed_vast_enabled && $is_vast_key_expired ? 1 : 0);
}

$admin_notification_objects = 0;
foreach ($ad_spots as $ad_spot)
{
	if ($ad_spot['is_debug_enabled'] == 1)
	{
		$admin_notification_objects++;
	}
}
add_admin_notification('theme.advertising.debug', $admin_notification_objects);

$profiles = get_vast_profiles();

$admin_notification_objects = 0;
foreach ($profiles as $profile)
{
	if ($profile['is_debug_enabled'] == 1)
	{
		$admin_notification_objects++;
	}
}
add_admin_notification('settings.vast_profiles.debug', $admin_notification_objects);

$website_ui_data = unserialize(@file_get_contents("$config[project_path]/admin/data/system/website_ui_params.dat"));
add_admin_notification('settings.website.disabled', intval($website_ui_data['DISABLE_WEBSITE']));

$stats_params = unserialize(@file_get_contents("$config[project_path]/admin/data/system/stats_params.dat"));
add_admin_notification('settings.stats.performance_debug', intval($stats_params['collect_performance_stats']));

sql_update("update $config[tables_prefix_multi]admin_processes set last_exec_date=?, last_exec_duration=?, status_data=? where pid='cron_check_db'", date('Y-m-d H:i:s', $start_time), time() - $start_time, serialize([]));

log_output('');
log_output('INFO  Finished');

flock($lock, LOCK_UN);
fclose($lock);

function check_table_status($table)
{
	global $config;

	if (is_file("$config[project_path]/admin/data/engine/checks/mysql_corrupted.dat"))
	{
		$result = mr2array(sql_pr("check table $table medium"));
		foreach ($result as $row)
		{
			if (strtolower($row['Msg_type']) == 'error' || strtolower($row['Msg_type']) == 'warning')
			{
				log_output("Repairing table $table");
				sql_pr("repair table $table");
				return;
			}
		}
	} else
	{
		$result = mr2string(sql_pr("select count(*) from $table"));
		if ($result === '')
		{
			log_output("Repairing table $table");
			sql_pr("repair table $table");
		}
	}
}

function check_path($file)
{
	global $config, $has_versions;

	if (!is_file($file))
	{
		return;
	}
	if (filesize($file) > 1024 * 1024)
	{
		return;
	}
	$path = str_replace($config['project_path'], '', $file);
	$file_content = @file_get_contents($file);
	$hash_check = md5($file_content);

	$last_version = mr2array_single(sql_pr("select version, hash from $config[tables_prefix_multi]file_history where path=? order by version desc limit 1", $path));
	if ($hash_check != $last_version['hash'])
	{
		sql_insert("insert into $config[tables_prefix_multi]file_history set path=?, hash=?, version=?, file_content=?, user_id=0, username='filesystem', added_date=?, is_modified=?", $path, $hash_check, intval($last_version['version']) + 1, nvl($file_content), date('Y-m-d H:i:s', filectime($file)), $has_versions ? 1 : 0);
	}
}

function check_advertising($file_content, $path, $time)
{
	global $config;

	$path = str_replace($config['project_path'], '', $path);
	$hash_check = md5($file_content);

	$last_version = mr2array_single(sql_pr("select version, hash from $config[tables_prefix_multi]file_history where path=? order by version desc limit 1", $path));
	if ($hash_check != $last_version['hash'])
	{
		sql_insert("insert into $config[tables_prefix_multi]file_history set path=?, hash=?, version=?, file_content=?, user_id=0, username='filesystem', added_date=?, is_modified=?", $path, $hash_check, intval($last_version['version']) + 1, nvl($file_content), date('Y-m-d H:i:s', $time), intval($last_version['version']) > 0 ? 1 : 0);
	}
}

function log_output($message)
{
	if (!$message)
	{
		echo "\n";
	} else
	{
		echo date('[Y-m-d H:i:s] ') . $message . "\n";
	}
}
