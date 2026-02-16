<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/

function neuroscoreInit()
{
	global $config;

	$plugin_path = "$config[project_path]/admin/data/plugins/neuroscore";
	mkdir_recursive($plugin_path);

	if (is_file("$plugin_path/data.dat"))
	{
		$data = @unserialize(file_get_contents("$plugin_path/data.dat"));
		if (intval($data['score_is_enabled']) == 1)
		{
			sql_insert("insert into $config[tables_prefix_multi]admin_processes set pid='cron_plugins.neuroscore', exec_interval=300, status_data='a:0:{}'");
		}
	} else
	{
		$data = [];
		file_put_contents("$plugin_path/data.dat", serialize($data), LOCK_EX);
	}
}

function neuroscoreIsEnabled()
{
	global $config;

	neuroscoreInit();
	$plugin_path = "$config[project_path]/admin/data/plugins/neuroscore";
	if (is_file("$plugin_path/data.dat"))
	{
		$data = @unserialize(file_get_contents("$plugin_path/data.dat"));
		if (intval($data['score_is_enabled']) == 1)
		{
			return true;
		}
	}
	return false;
}

function neuroscoreGetNotificationsInfo()
{
	return [
			'plugins.neuroscore.debug' => [
					'severity' => 'info',
					'locale_key' => 'notification_debug',
			], 'plugins.neuroscore.balance' => [
					'severity' => 'info',
					'locale_key' => 'notification_balance',
			]
	];
}

function neuroscoreShow()
{
	global $config, $lang, $errors, $page_name, $list_messages;

	neuroscoreInit();
	$plugin_path = "$config[project_path]/admin/data/plugins/neuroscore";

	$errors = null;

	if ($_GET['action'] == 'get_log')
	{
		download_log_file("$config[project_path]/admin/logs/plugins/neuroscore.txt");
		die;
	} elseif ($_GET['action'] == 'get_debug_log')
	{
		download_log_file("$config[project_path]/admin/logs/plugins/neuroscore_debug.txt");
		die;
	}

	if ($_POST['action'] == 'save')
	{
		foreach ($_POST as $post_field_name => $post_field_value)
		{
			if (!is_array($post_field_value))
			{
				$_POST[$post_field_name] = trim($post_field_value);
			}
		}

		if (intval($_POST['score_apply_to_feeds_type']) == 0)
		{
			$_POST['score_apply_to_feeds'] = [];
		}
		if (intval($_POST['score_screenshot_retain_option']) == 0)
		{
			$_POST['score_screenshot_retain_count'] = '0';
		}

		if (validate_field('empty', $_POST['api_key'], $lang['plugins']['neuroscore']['field_api_key']))
		{
			$balance_response = neuroscoreQueryAPI('GET', 'balance', [], $_POST);
			if ($balance_response['code'] != 200)
			{
				$errors[] = $lang['plugins']['neuroscore']['error_invalid_api_response_code'];
			} elseif (!isset($balance_response['data']['balance_usd']))
			{
				$errors[] = $lang['plugins']['neuroscore']['error_invalid_api_response_format'];
			} else
			{
				$_POST['balance_usd'] = $balance_response['data']['balance_usd'];
			}
		}

		if ($_POST['score_screenshot_max_count'] != '')
		{
			validate_field('empty_int', $_POST['score_screenshot_max_count'], $lang['plugins']['neuroscore']['field_score_screenshot_max_count']);
		}
		if (intval($_POST['score_screenshot_retain_option']) == 1)
		{
			validate_field('empty_int', $_POST['score_screenshot_retain_count'], $lang['plugins']['neuroscore']['field_score_screenshot_retain']);
		}

		if (intval($_POST['score_is_enabled']) == 1)
		{
			validate_field('empty', $_POST['score_apply_to'], $lang['plugins']['neuroscore']['field_apply_to']);
		}

		if (!is_writable("$plugin_path/data.dat"))
		{
			$errors[] = get_aa_error('filesystem_permission_write', "$plugin_path/data.dat");
		}

		if (!is_array($errors))
		{
			$save_data = @unserialize(file_get_contents("$plugin_path/data.dat"));
			$save_data['api_key'] = $_POST['api_key'];
			$save_data['balance_usd'] = $_POST['balance_usd'];
			$save_data['on_empty_balance'] = intval($_POST['on_empty_balance']);
			$save_data['is_debug_enabled'] = intval($_POST['is_debug_enabled']);

			$save_data['score_is_enabled'] = intval($_POST['score_is_enabled']);
			$save_data['score_screenshot_type'] = intval($_POST['score_screenshot_type']);
			$save_data['score_screenshot_max_count'] = intval($_POST['score_screenshot_max_count']);
			$save_data['score_screenshot_retain_count'] = intval($_POST['score_screenshot_retain_count']);
			$save_data['score_apply_to'] = $_POST['score_apply_to'] ?? [];
			$save_data['score_apply_to_feeds'] = $_POST['score_apply_to_feeds'] ? array_map('intval', $_POST['score_apply_to_feeds']) : [];

			file_put_contents("$plugin_path/data.dat", serialize($save_data), LOCK_EX);

			if (intval($_POST['is_debug_enabled']) == 0)
			{
				@unlink("$config[project_path]/admin/logs/plugins/neuroscore_debug.txt");
			}
			add_admin_notification('plugins.neuroscore.debug', intval($_POST['is_debug_enabled']));
			add_admin_notification('plugins.neuroscore.balance', intval($_POST['score_is_enabled']) == 1 && floatval($_POST['balance_usd']) < 2 ? 1 : 0);

			if (intval($_POST['score_is_enabled']) == 1)
			{
				sql_insert("insert into $config[tables_prefix_multi]admin_processes set pid='cron_plugins.neuroscore', exec_interval=300, status_data='a:0:{}'");
			} else
			{
				sql_delete("delete from $config[tables_prefix_multi]admin_processes where pid='cron_plugins.neuroscore'");
			}

			if (intval($_POST['score_is_enabled']) == 1)
			{
				get_page('', "https://www.kernel-scripts.com/track_feature.php?feature=neuroscore&url=$config[project_url]&api_key=" . urlencode($_POST['api_key']), '', '', 1, 0, 5, '');
			}

			return_ajax_success("$page_name?plugin_id=neuroscore");
		} else
		{
			return_ajax_errors($errors);
		}
	}

	$_POST = @unserialize(file_get_contents("$plugin_path/data.dat"));
	$_POST['feeds'] = mr2array(sql_pr("select * from $config[tables_prefix]videos_feeds_import"));

	if (is_file("$config[project_path]/admin/logs/plugins/neuroscore_debug.txt"))
	{
		$_POST['is_debug_enabled'] = 1;
	}

	if (!is_writable($plugin_path))
	{
		$_POST['errors'][] = bb_code_process(get_aa_error('filesystem_permission_write', $plugin_path));
	} elseif (!is_writable("$plugin_path/data.dat"))
	{
		$_POST['errors'][] = bb_code_process(get_aa_error('filesystem_permission_write', "$plugin_path/data.dat"));
	}
	if (isset($_SESSION['admin_notifications']['list']['plugins.neuroscore.debug']['title']))
	{
		$list_messages[] = $lang['notifications']['warning_prefix'] . $_SESSION['admin_notifications']['list']['plugins.neuroscore.debug']['title'];
	}
	if (isset($_SESSION['admin_notifications']['list']['plugins.neuroscore.balance']['title']))
	{
		$list_messages[] = $lang['notifications']['warning_prefix'] . $_SESSION['admin_notifications']['list']['plugins.neuroscore.balance']['title'];
	}
}

function neuroscoreCron()
{
	global $config;

	require_once 'setup.php';
	require_once 'functions_base.php';
	require_once 'functions_screenshots.php';
	require_once 'functions_admin.php';
	require_once 'pclzip.lib.php';

	ini_set('display_errors', 1);

	$start_time = time();

	neuroscoreInit();
	$plugin_path = "$config[project_path]/admin/data/plugins/neuroscore";

	$data = @unserialize(file_get_contents("$plugin_path/data.dat"));

	$memory_limit = mr2number(sql("select value from $config[tables_prefix]options where variable='LIMIT_MEMORY'"));
	if ($memory_limit == 0)
	{
		$memory_limit = 512;
	}
	ini_set('memory_limit', "{$memory_limit}M");

	neuroscoreLog('INFO  Starting neuroscore plugin', true);
	neuroscoreLog('INFO  Memory limit: ' . ini_get('memory_limit'), true);

	$balance_response = neuroscoreQueryAPI('GET', 'balance', []);
	neuroscoreLog("INFO  Balance: \${$balance_response['data']['balance_usd']}", true);

	add_admin_notification('plugins.neuroscore.balance', intval($data['score_is_enabled']) == 1 && floatval($balance_response['data']['balance_usd']) < 2 ? 1 : 0);

	$scoring_tasks_finalized = 0;
	if ($data['score_is_enabled'] == 1)
	{
		$list_formats_overview = mr2array(sql("select * from $config[tables_prefix]formats_screenshots where status_id in (0,1) and group_id=1"));

		$running_tasks = mr2array(sql_pr("select * from $config[tables_prefix]videos_advanced_operations where operation_type_id=1 and operation_status_id=1"));
		if (count($running_tasks) > 0)
		{
			foreach ($running_tasks as $running_task)
			{
				$video_id = $running_task['video_id'];
				$dir_path = get_dir_by_id($video_id);
				$screen_source_dir = "$config[content_path_videos_sources]/$dir_path/$video_id/screenshots";
				$screen_target_dir = "$config[content_path_videos_screenshots]/$dir_path/$video_id";

				$response = neuroscoreQueryAPI('GET', "tasks/$running_task[operation_task_id]", []);
				if ($response['code'] == 200 && is_array($response['data']['response']))
				{
					$video_data = mr2array_single(sql_pr("select * from $config[tables_prefix]videos where video_id=?", $video_id));
					if (empty($video_data))
					{
						neuroscoreLog("INFO  Screenshot scoring: task completed for video $video_id, but video is deleted", true);

						log_video('', $video_id);
						log_video("INFO  Screenshot scoring: task completed, but video deleted", $video_id);
						sql_update("update $config[tables_prefix]videos_advanced_operations set operation_status_id=2, finished_date=? where video_id=? and operation_type_id=1", date('Y-m-d H:i:s'), $video_id);
						$scoring_tasks_finalized++;

						continue;
					}

					$scoring_data = [];
					$screenshots_data = @unserialize(file_get_contents("$screen_source_dir/info.dat")) ?: [];
					$rotator_data = null;
					if (is_file("$screen_source_dir/rotator.dat"))
					{
						$rotator_data = @unserialize(file_get_contents("$screen_source_dir/rotator.dat"));
					}
					for ($i = 1; $i <= $video_data['screen_amount']; $i++)
					{
						$screen_url = get_video_source_url($video_id, "screenshots/$i.jpg");
						foreach ($response['data']['response'] as $item)
						{
							if ($item['url'] == $screen_url)
							{
								$scoring_data[$i] = floatval($item['detection']['score']);
								if (isset($screenshots_data[$i]))
								{
									$screenshots_data[$i]['score'] = floatval($item['detection']['score']);
								} else
								{
									$screenshots_data[$i] = ['score' => floatval($item['detection']['score'])];
								}
								break;
							}
						}
						if (!isset($scoring_data[$i]))
						{
							$scoring_data[$i] = 0;
							if (isset($screenshots_data[$i]))
							{
								$screenshots_data[$i]['score'] = 0;
							} else
							{
								$screenshots_data[$i] = ['score' => 0];
							}
						}
					}
					arsort($scoring_data, SORT_NUMERIC);

					$scoring_data_str = '';
					foreach ($scoring_data as $k => $v)
					{
						$scoring_data_str .= "#$k: $v, ";
					}
					$scoring_data_str = trim($scoring_data_str, ' ,');

					log_video('', $video_id);
					log_video("INFO  Screenshot scoring: task completed, scores are: $scoring_data_str", $video_id);

					$removed_screenshots = [];
					$main = $video_data['screen_main'];
					$screen_amount = $video_data['screen_amount'];
					if ($data['score_screenshot_retain_count'] > 0 && $screen_amount > $data['score_screenshot_retain_count'] && count($scoring_data) > $data['score_screenshot_retain_count'])
					{
						$i = 1;
						foreach ($scoring_data as $screen => $weight)
						{
							if ($i == 1)
							{
								$main = $screen;
							}
							if ($i > $data['score_screenshot_retain_count'])
							{
								$removed_screenshots[] = "#$screen";
								log_video("INFO  Screenshot scoring: removing overview screenshot #{$screen} with weight $weight by neuroscore", $video_id);

								@unlink("$screen_source_dir/$screen.jpg");
								foreach ($list_formats_overview as $format)
								{
									@unlink("$screen_target_dir/$format[size]/$screen.jpg");
								}
								if (isset($screenshots_data[$screen]))
								{
									unset($screenshots_data[$screen]);
								}
								if (isset($rotator_data[$screen]))
								{
									unset($rotator_data[$screen]);
								}
							}
							$i++;
						}

						$last_index = 0;
						for ($i = 1; $i <= $screen_amount; $i++)
						{
							if (is_file("$screen_source_dir/$i.jpg"))
							{
								if ($last_index == $i - 1)
								{
									$last_index++;
								} else
								{
									$last_index++;
									if ($i == $main)
									{
										$main = $last_index;
									}
									if (!rename("$screen_source_dir/$i.jpg", "$screen_source_dir/$last_index.jpg"))
									{
										log_video("ERROR Failed to replace file $screen_source_dir/$last_index.jpg", $video_id);
									}
									foreach ($list_formats_overview as $format)
									{
										if (!rename("$screen_target_dir/$format[size]/$i.jpg", "$screen_target_dir/$format[size]/$last_index.jpg"))
										{
											log_video("ERROR Failed to replace file $screen_target_dir/$format[size]/$last_index.jpg", $video_id);
										}
									}
									if (isset($screenshots_data[$i]))
									{
										$screenshots_data[$last_index] = $screenshots_data[$i];
										unset($screenshots_data[$i]);
									}
									if (isset($rotator_data[$i]))
									{
										$rotator_data[$last_index] = $rotator_data[$i];
										unset($rotator_data[$i]);
									}
								}
							}
						}

						for ($i = 1; $i <= $screen_amount; $i++)
						{
							if (!is_file("$screen_source_dir/$i.jpg"))
							{
								copy("$screen_source_dir/$main.jpg", "$screen_source_dir/$i.jpg");
								foreach ($list_formats_overview as $format)
								{
									copy("$screen_target_dir/$format[size]/$main.jpg", "$screen_target_dir/$format[size]/$i.jpg");
								}
							}
						}
						sql_insert("insert into $config[tables_prefix]background_tasks_postponed set type_id=8, video_id=?, data=?, added_date=?, due_date=DATE_ADD(added_date, INTERVAL 48 HOUR)", $video_id, serialize(['old_screen_amount' => $screen_amount]), date('Y-m-d H:i:s'));

						if (isset($rotator_data))
						{
							@file_put_contents("$screen_source_dir/rotator.dat", serialize($rotator_data), LOCK_EX);
						}

						$screen_amount = intval($data['score_screenshot_retain_count']);
						foreach ($list_formats_overview as $format)
						{
							if ($format['is_create_zip'] == 1)
							{
								log_video("INFO  Screenshot scoring: replacing screenshots ZIP for \"$format[title]\" format", $video_id);
								@unlink("$screen_target_dir/$format[size]/$video_id-$format[size].zip");

								$zip_files_to_add = array();
								for ($i = 1; $i <= $screen_amount; $i++)
								{
									$zip_files_to_add[] = "$screen_target_dir/$format[size]/$i.jpg";
								}
								$zip = new PclZip("$screen_target_dir/$format[size]/$video_id-$format[size].zip");
								$zip->create($zip_files_to_add, $p_add_dir = '', $p_remove_dir = "$screen_target_dir/$format[size]");
							}
						}
					} else
					{
						$i = 1;
						foreach ($scoring_data as $screen => $weight)
						{
							if ($i == 1)
							{
								$main = $screen;
								break;
							}
						}
					}

					if ($video_data['screen_main'] != $main)
					{
						log_video("INFO  Screenshot scoring: changing main screenshot from #{$video_data['screen_main']} to #$main", $video_id);
					}

					$video_formats = get_video_formats($video_id, $video_data['file_formats']);
					copy("$screen_source_dir/$main.jpg", "$screen_target_dir/preview.jpg");
					foreach ($video_formats as $format)
					{
						resize_image('need_size_no_composite', "$screen_target_dir/preview.jpg", "$screen_target_dir/preview{$format['postfix']}.jpg", $format['dimensions'][0] . 'x' . $format['dimensions'][1]);
					}

					@file_put_contents("$screen_source_dir/info.dat", serialize($screenshots_data), LOCK_EX);
					sql_pr("update $config[tables_prefix]videos set screen_amount=?, screen_main=? where video_id=?", $screen_amount, $main, $video_id);

					sql_update("update $config[tables_prefix]videos_advanced_operations set operation_status_id=2, finished_date=? where video_id=? and operation_type_id=1", date('Y-m-d H:i:s'), $video_id);
					neuroscoreLog("INFO  Screenshot scoring: task completed for video $video_id, scores are: $scoring_data_str" . (count($removed_screenshots) > 0 ? ', removed ' . implode(', ', $removed_screenshots) . ' screenshots' : ''), true);
					$scoring_tasks_finalized++;
				} else
				{
					neuroscoreLog("INFO  Screenshot scoring: task not yet finished for video $video_id", true);

					log_video('', $video_id);
					log_video("INFO  Screenshot scoring: task not yet finished", $video_id);
				}
			}
		}

		if ($balance_response['data']['balance_points'] > 10000)
		{
			$postponed_tasks = mr2array(sql_pr("select * from $config[tables_prefix]videos_advanced_operations where operation_type_id=1 and operation_status_id=0"));
			if (count($postponed_tasks) > 0)
			{
				neuroscoreLog('INFO  Starting postponed tasks', true);
				foreach ($postponed_tasks as $postponed_task)
				{
					$video_id = $postponed_task['video_id'];
					$video_data = mr2array_single(sql_pr("select * from $config[tables_prefix]videos where video_id=?", $video_id));

					if (empty($video_data))
					{
						sql_update("delete from $config[tables_prefix]videos_advanced_operations where video_id=? and operation_type_id=1", $video_id);
						neuroscoreLog("INFO  Screenshot scoring: $video_id deleted", true);

						continue;
					}

					$task_data = ['tasks' => ['score'], 'urls' => [], 'referrer' => '8ecf2c2c-093c-52fd-8997-cbc9e9779a6c'];

					$screenshots_count = $video_data['screen_amount'];
					if ($data['score_screenshot_max_count'] > 0)
					{
						$screenshots_count = min($screenshots_count, $data['score_screenshot_max_count']);
					}
					for ($i = 1; $i <= $screenshots_count; $i++)
					{
						$task_data['urls'][] = get_video_source_url($video_id, "screenshots/$i.jpg");
					}

					$response = neuroscoreQueryAPI('POST', 'tasks', $task_data);
					if ($response['code'] == 202 && $response['data']['task_id'] != '')
					{
						sql_update("update $config[tables_prefix]videos_advanced_operations set operation_status_id=1, operation_task_id=?", $response['data']['task_id']);
						neuroscoreLog("INFO  Screenshot scoring: task submitted for video $video_id => checking progress on background (task #{$response['data']['task_id']})", true);

						log_video('', $video_id);
						log_video("INFO  Screenshot scoring: task submitted => checking progress on background (task #{$response['data']['task_id']})", $video_id);
					}
				}
			}
		}
	}

	sql_update("update $config[tables_prefix_multi]admin_processes set last_exec_date=?, last_exec_duration=?, status_data=? where pid='cron_plugins.neuroscore'", date('Y-m-d H:i:s', $start_time), time() - $start_time, serialize([]));
	neuroscoreLog("INFO  Total finalized $scoring_tasks_finalized scoring tasks", true);
}

function neuroscoreQueryAPI($method, $endpoint, $params = [], $test_mode = null)
{
	global $config;

	neuroscoreInit();
	$plugin_path = "$config[project_path]/admin/data/plugins/neuroscore";

	$data = @unserialize(file_get_contents("$plugin_path/data.dat"));
	if (is_array($test_mode))
	{
		$data = $test_mode;
	}
	if (!is_array($data) || !$data['api_key'])
	{
		return [];
	}

	if (!in_array(strtoupper($method), ['GET', 'POST']))
	{
		return [];
	}

	$is_debug_enabled = false;
	if (intval($data['is_debug_enabled']) == 1)
	{
		$is_debug_enabled = true;
	}

	$api_params = '';
	if (count($params) > 0)
	{
		$api_params = json_encode($params);
	}

	$api_url = "https://api.neuroscore.ai/api/v1/$endpoint";
	$headers = [
			"Accept: application/json",
			"Content-Type: application/json",
			"X-Api-Key: $data[api_key]",
	];

	$curl = curl_init();
	curl_setopt_array($curl, array(
					CURLOPT_URL => $api_url,
					CURLOPT_RETURNTRANSFER => true,
					CURLOPT_ENCODING => '',
					CURLOPT_FOLLOWLOCATION => 1,
					CURLOPT_SSL_VERIFYPEER => false,
					CURLOPT_SSL_VERIFYHOST => false,
					CURLOPT_TIMEOUT => 20,
					CURLOPT_HTTP_VERSION => CURL_HTTP_VERSION_1_1,
					CURLOPT_CUSTOMREQUEST => strtoupper($method),
					CURLOPT_HTTPHEADER => $headers,
			)
	);
	if (strtoupper($method) != 'GET' && $api_params)
	{
		curl_setopt($curl, CURLOPT_POSTFIELDS, $api_params);
		if ($is_debug_enabled)
		{
			file_put_contents("$config[project_path]/admin/logs/plugins/neuroscore_debug.txt", "[" . date("Y-m-d H:i:s") . "] POST data -------------- \n\n$api_params\n\n", FILE_APPEND | LOCK_EX);
		}
	}

	$verbose = null;
	if ($is_debug_enabled)
	{
		$verbose = fopen('php://temp', 'w+');
		curl_setopt($curl, CURLOPT_VERBOSE, true);
		curl_setopt($curl, CURLOPT_STDERR, $verbose);
	}

	$result = [];

	$response = curl_exec($curl);
	if ($response)
	{
		$response = @json_decode($response, true);
		if ($response && $response['data'])
		{
			$result['data'] = $response['data'];
		}
	}
	if (curl_errno($curl))
	{
		file_put_contents("$config[project_path]/admin/logs/log_curl_errors.txt", "[" . date("Y-m-d H:i:s") . "] [" . curl_errno($curl) . "] " . curl_error($curl) . "\n", FILE_APPEND | LOCK_EX);
	}

	if ($verbose)
	{
		rewind($verbose);
		file_put_contents("$config[project_path]/admin/logs/plugins/neuroscore_debug.txt", "[" . date("Y-m-d H:i:s") . "] CURL request -------------- \n\n" . stream_get_contents($verbose) . "\n", FILE_APPEND | LOCK_EX);
	}

	if ($response && $is_debug_enabled)
	{
		file_put_contents("$config[project_path]/admin/logs/plugins/neuroscore_debug.txt", "[" . date("Y-m-d H:i:s") . "] RESPONSE data -------------- \n\n" . json_encode($response) . "\n\n", FILE_APPEND | LOCK_EX);
	}

	$result['code'] = curl_getinfo($curl, CURLINFO_RESPONSE_CODE);
	if (intval($response['code']) > 0)
	{
		$result['code'] = $response['code'];
		$result['message'] = trim($response['message']);
	}
	curl_close($curl);

	return $result;
}

function neuroscoreLog($message, $full_date = false)
{
	if ($full_date)
	{
		echo date('[Y-m-d H:i:s] ') . $message . "\n";
	} else
	{
		echo date("...... [H:i:s] ") . $message . "\n";
	}
}

if ($_SERVER['argv'][1] == 'exec' && $_SERVER['DOCUMENT_ROOT'] == '')
{
	require_once 'setup.php';
	require_once 'functions_base.php';
	require_once 'functions.php';

	$object_type = $_SERVER['argv'][2];
	$object_id = intval($_SERVER['argv'][3]);
	$object_state = trim($_SERVER['argv'][4]);

	if ($object_type != 'video')
	{
		return;
	}

	$data = [];

	$plugin_path = "$config[project_path]/admin/data/plugins/neuroscore";
	if (is_file("$plugin_path/data.dat"))
	{
		$data = @unserialize(file_get_contents("$plugin_path/data.dat"));
	}

	if (intval($data['score_is_enabled']) == 0)
	{
		return;
	}

	$video_id = $object_id;
	$dir_path = get_dir_by_id($video_id);
	$video_data = mr2array_single(sql_pr("select * from $config[tables_prefix]videos where video_id=?", $video_id));

	$execution_mode = 'manual';
	if ($object_state == 'new')
	{
		if ($video_data['feed_id'] > 0)
		{
			$execution_mode = 'feeds';
		} elseif ($video_data['gallery_url'] != '')
		{
			$execution_mode = 'grabbers';
		} else
		{
			switch (mr2number(sql_pr("select action_id from $config[tables_prefix]admin_audit_log where object_id=? and object_type_id=1 order by record_id asc limit 1", $video_id)))
			{
				case 100:
					$execution_mode = 'admins';
					break;
				case 110:
					$execution_mode = 'import';
					break;
				case 120:
					$execution_mode = 'feeds';
					break;
				case 130:
					$execution_mode = 'ftp';
					break;
				case 140:
					$execution_mode = 'site';
					break;
				default:
					$execution_mode = 'unknown';
			}
		}
	}

	if (intval($data['score_is_enabled']) == 1)
	{
		$submit_screenshot_scoring = true;
		if (!in_array($execution_mode, $data['score_apply_to']))
		{
			neuroscoreLog("INFO  Screenshot scoring: execution mode is not enabled in plugin settings ($execution_mode)");
			$submit_screenshot_scoring = false;
		} elseif ($execution_mode == 'feeds' && @count($data['score_apply_to_feeds']) > 0)
		{
			if (!in_array($video_data['feed_id'], $data['score_apply_to_feeds']))
			{
				neuroscoreLog("INFO  Screenshot scoring: new video added by feed not enabled in plugin settings ($video_data[feed_id])");
				$submit_screenshot_scoring = false;
			}
		}

		if ($submit_screenshot_scoring)
		{
			if (mr2number(sql_pr("select count(*) from $config[tables_prefix]videos_advanced_operations where video_id=? and operation_type_id=1", $video_id)) > 0)
			{
				neuroscoreLog('INFO  Screenshot scoring: skipping this video as it already has screenshot scoring task scheduled or submitted');
			} else
			{
				$task_data = ['tasks' => ['score'], 'urls' => [], 'referrer' => '8ecf2c2c-093c-52fd-8997-cbc9e9779a6c'];
				$screenshots_data = @unserialize(file_get_contents("$config[content_path_videos_sources]/$dir_path/$video_id/screenshots/info.dat")) ?: [];

				$screenshots_count = $video_data['screen_amount'];
				if ($data['score_screenshot_max_count'] > 0)
				{
					$screenshots_count = min($screenshots_count, $data['score_screenshot_max_count']);
				}
				for ($i = 1; $i <= $screenshots_count; $i++)
				{
					$screenshot_type = 'auto';
					if (isset($screenshots_data[$i]))
					{
						$screenshot_type = $screenshots_data[$i]['type'];
					}
					if ($screenshot_type == 'uploaded' && $data['score_screenshot_type'] == 1)
					{
						neuroscoreLog('INFO  Screenshot scoring: skipping this video as it has manually uploaded screenshots');
						$submit_screenshot_scoring = false;
						break;
					}
					$task_data['urls'][] = get_video_source_url($video_id, "screenshots/$i.jpg");
				}

				if ($submit_screenshot_scoring)
				{
					$response = neuroscoreQueryAPI('POST', 'tasks', $task_data);
					if ($response['code'] == 202 && $response['data']['task_id'] != '')
					{
						sql_insert("insert into $config[tables_prefix]videos_advanced_operations set video_id=?, operation_type_id=1, operation_status_id=1, operation_task_id=?, added_date=?", $video_id, $response['data']['task_id'], date('Y-m-d H:i:s'));
						neuroscoreLog("INFO  Screenshot scoring: task submitted => checking progress on background (task #{$response['data']['task_id']})");
					} elseif ($data['on_empty_balance'] == 0)
					{
						sql_insert("insert into $config[tables_prefix]videos_advanced_operations set video_id=?, operation_type_id=1, operation_status_id=0, added_date=?", $video_id, date('Y-m-d H:i:s'));
						neuroscoreLog('INFO  Screenshot scoring: task rejected => postponed for the future');
					} else
					{
						neuroscoreLog('ERROR Screenshot scoring: task rejected => ignored');
					}
				}
			}
		}
	}
}

if ($_SERVER['argv'][1] == 'cron' && $_SERVER['DOCUMENT_ROOT'] == '')
{
	require_once 'setup.php';
	require_once 'functions_base.php';
	require_once 'functions.php';

	$lock_file = "$config[project_path]/admin/data/plugins/neuroscore/cron.lock";
	if (!is_file($lock_file))
	{
		file_put_contents($lock_file, '1', LOCK_EX);
	}

	$lock = fopen($lock_file, 'r+');
	if (!flock($lock, LOCK_EX | LOCK_NB))
	{
		die('Already locked');
	}

	neuroscoreCron();

	flock($lock, LOCK_UN);
	fclose($lock);
	die;
}

if ($_SERVER['argv'][1] == 'test' && $_SERVER['DOCUMENT_ROOT'] == '')
{
	echo "OK";
}
