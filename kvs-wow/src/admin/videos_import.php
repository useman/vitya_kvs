<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/
require_once('include/setup.php');
require_once('include/setup_smarty.php');
require_once('include/functions_base.php');
require_once('include/functions.php');
require_once('include/check_access.php');
require_once('include/pclzip.lib.php');

$table_name="$config[tables_prefix]videos";
$table_key_name="video_id";

$errors = null;

if ($_REQUEST['action']=='progress' || $_REQUEST['action']=='progress2')
{
	$import_id=intval($_REQUEST['import_id']);
	$pc=intval(@file_get_contents("$config[temporary_path]/import-progress-$import_id.dat"));
	header("Content-Type: text/xml");

	if ($pc==100)
	{
		if ($_REQUEST['action']=='progress')
		{
			$location="<location>$page_name?action=import_start&amp;import_id=$import_id</location>";
		} else {
			$location="<location>videos.php</location>";
		}
		@unlink("$config[temporary_path]/import-progress-$import_id.dat");
	}
	echo "<progress-status><percents>$pc</percents>$location</progress-status>"; die;
}

$options=get_options();
if ($options['VIDEO_FIELD_1_NAME']=='') {$options['VIDEO_FIELD_1_NAME']=$lang['settings']['custom_field_1'];}
if ($options['VIDEO_FIELD_2_NAME']=='') {$options['VIDEO_FIELD_2_NAME']=$lang['settings']['custom_field_2'];}
if ($options['VIDEO_FIELD_3_NAME']=='') {$options['VIDEO_FIELD_3_NAME']=$lang['settings']['custom_field_3'];}

if ($options['VIDEOS_IMPORT_PRESETS']<>'')
{
	$VIDEOS_IMPORT_PRESETS=@unserialize($options['VIDEOS_IMPORT_PRESETS']);
}
if ($_POST['preset_id']<>'' && $_POST['preset_name']=='' && $_POST['action']=='start_import')
{
	$_POST['preset_name']=$_POST['preset_id'];
}
if ($_POST['preset_name']<>'')
{
	$name=$_POST['preset_name'];
	for ($i=1;$i<=999;$i++)
	{
		if (!isset($_POST["field$i"]))
		{
			$fields_amount=$i-1;break;
		}
	}
	$_POST['fields_amount']=$fields_amount;
	$post_date_randomization_from=intval($_POST["post_date_randomization_from_Year"])."-".intval($_POST["post_date_randomization_from_Month"])."-".intval($_POST["post_date_randomization_from_Day"]);
	$post_date_randomization_to=intval($_POST["post_date_randomization_to_Year"])."-".intval($_POST["post_date_randomization_to_Month"])."-".intval($_POST["post_date_randomization_to_Day"]);
	$_POST['post_date_randomization_from']=$post_date_randomization_from;
	$_POST['post_date_randomization_to']=$post_date_randomization_to;

	$temp_data=$_POST;
	unset($temp_data['action']);
	unset($temp_data['data']);
	unset($temp_data['file']);
	unset($temp_data['file_hash']);
	$VIDEOS_IMPORT_PRESETS[$name]=$temp_data;

	if ($temp_data['is_default_preset']==1)
	{
		foreach ($VIDEOS_IMPORT_PRESETS as $k=>$preset)
		{
			if ($k<>$name && $preset['is_default_preset']==1)
			{
				$VIDEOS_IMPORT_PRESETS[$k]['is_default_preset']=0;
			}
		}
	}

	sql_pr("update $config[tables_prefix]options set value=? where variable='VIDEOS_IMPORT_PRESETS'",serialize($VIDEOS_IMPORT_PRESETS));
}
if ($_GET['action']!='back_import' && !isset($_GET['preset_id']) && count($_POST)==0 && is_array($VIDEOS_IMPORT_PRESETS))
{
	foreach ($VIDEOS_IMPORT_PRESETS as $k=>$preset)
	{
		if ($preset['is_default_preset']==1)
		{
			$_GET['preset_id']=$k;
			break;
		}
	}
}
if (isset($_POST['delete_preset']) && isset($_POST['preset_id']))
{
	unset($VIDEOS_IMPORT_PRESETS[$_POST['preset_id']]);
	sql_pr("update $config[tables_prefix]options set value=? where variable='VIDEOS_IMPORT_PRESETS'",serialize($VIDEOS_IMPORT_PRESETS));

	$_SESSION['messages'][]=$lang['videos']['success_message_import_export_preset_removed'];
	return_ajax_success("$page_name");
} elseif (isset($_GET['preset_id']))
{
	$_POST=$VIDEOS_IMPORT_PRESETS[$_GET['preset_id']];
}

$list_formats_videos=mr2array(sql("select * from $config[tables_prefix]formats_videos where status_id in (1,2) order by title"));

if ($_POST['action']=='start_import')
{
	$is_post_date_randomization=intval($_POST['is_post_date_randomization']);
	$is_post_date_randomization_days=intval($_POST['is_post_date_randomization_days']);
	$is_post_time_randomization=intval($_POST['is_post_time_randomization']);
	$is_new_import=intval($_POST['import_mode'])==0;
	$separator=$_POST['separator'];
	$line_separator=$_POST['line_separator'];

	$separator=str_replace("\\r","\r",$separator);
	$separator=str_replace("\\n","\n",$separator);
	$separator=str_replace("\\t","\t",$separator);
	$_POST['separator_modified']=$separator;

	$line_separator=str_replace("\\r","\r",$line_separator);
	$line_separator=str_replace("\\n","\n",$line_separator);
	$line_separator=str_replace("\\t","\t",$line_separator);
	$_POST['line_separator_modified']=$line_separator;

	for ($i=1;$i<=999;$i++)
	{
		if (!isset($_POST["field$i"]))
		{
			$fields_amount=$i-1;break;
		}
	}
	$_POST['fields_amount']=$fields_amount;
	$fields_selected_amount=0;
	for ($i=1;$i<=$fields_amount;$i++)
	{
		if ($_POST["field$i"]<>'')
		{
			$fields_selected_amount++;
		}
	}

	if ($_POST["file_hash"]=='' && $_POST["data"]=='')
	{
		validate_field('empty',"",$lang['videos']['import_field_data_text']);
	}

	validate_field('empty',$_POST['separator'],$lang['videos']['import_export_field_separator_fields']);
	validate_field('empty',$_POST['line_separator'],$lang['videos']['import_export_field_separator_lines']);

	$import_fields_list = [];
	$is_error = 1;
	$is_id_error = 1;
	for ($i = 1; $i <= $fields_amount; $i++)
	{
		if ($_POST["field$i"])
		{
			if (trim($_POST["field$i"]) != 'skip')
			{
				$is_error = 0;
				if (trim($_POST["field$i"]) == 'video_id')
				{
					$is_id_error = 0;
				}
				if (in_array(trim($_POST["field$i"]), $import_fields_list))
				{
					$errors[] = get_aa_error('import_fields_duplication', str_replace('%1%', $i, $lang['videos']['import_export_field']));
				} elseif (!$is_new_import && (in_array(trim($_POST["field$i"]), ['video_file', 'gallery_url', 'server_group', 'screenshot_main_number', 'screenshot_main_source', 'overview_screenshots_zip', 'overview_screenshots_sources', 'poster_main_number', 'posters_zip', 'posters_sources']) || strpos(trim($_POST["field$i"]), 'format_video_') === 0))
				{
					$errors[] = get_aa_error('import_fields_update_not_supported', str_replace('%1%', $i, $lang['videos']['import_export_field']));
				}
				$import_fields_list[] = trim($_POST["field$i"]);
			}
		}
	}
	if ($is_error)
	{
		$errors[] = get_aa_error('import_fields_required', $lang['videos']['import_divider_fields']);
	} elseif (!$is_new_import && $is_id_error)
	{
		$errors[] = get_aa_error('import_fields_update_id_required', $lang['videos']['import_divider_fields']);
	}
	if (!is_array($errors))
	{
		$is_fields_selected = 1;
	}

	if ($is_new_import)
	{
		if ($_POST['content_source'] != '')
		{
			if (mr2number(sql_pr("select count(*) from $config[tables_prefix]content_sources where title=?", $_POST['content_source'])) == 0)
			{
				$errors[] = get_aa_error('invalid_content_source', $lang['videos']['import_field_content_source']);
			}
		}

		if ($is_post_time_randomization == 1)
		{
			$post_time_from = array(0, 0);
			if (strpos($_POST['post_time_randomization_from'], ":") !== false)
			{
				$temp = explode(":", $_POST['post_time_randomization_from']);
				if (intval($temp[0]) >= 0 && intval($temp[0]) < 24)
				{
					$post_time_from[0] = $temp[0];
				}
				if (intval($temp[1]) >= 0 && intval($temp[1]) < 60)
				{
					$post_time_from[1] = $temp[1];
				}
			}
			$post_time_from = $post_time_from[0] * 3600 + $post_time_from[1] * 60;

			$post_time_to = array(0, 0);
			if (strpos($_POST['post_time_randomization_to'], ":") !== false)
			{
				$temp = explode(":", $_POST['post_time_randomization_to']);
				if (intval($temp[0]) >= 0 && intval($temp[0]) < 24)
				{
					$post_time_to[0] = $temp[0];
				}
				if (intval($temp[1]) >= 0 && intval($temp[1]) < 60)
				{
					$post_time_to[1] = $temp[1];
				}
			}
			$post_time_to = $post_time_to[0] * 3600 + $post_time_to[1] * 60;

			if ($post_time_from > $post_time_to)
			{
				$errors[] = get_aa_error('invalid_time_range', $lang['videos']['import_field_post_date']);
			}
		}

		if ($is_post_date_randomization == 1)
		{
			if (intval($_POST['post_date_randomization_option']) == 0)
			{
				$post_date_randomization_from = intval($_POST["post_date_randomization_from_Year"]) . "-" . intval($_POST["post_date_randomization_from_Month"]) . "-" . intval($_POST["post_date_randomization_from_Day"]);
				$post_date_randomization_to = intval($_POST["post_date_randomization_to_Year"]) . "-" . intval($_POST["post_date_randomization_to_Month"]) . "-" . intval($_POST["post_date_randomization_to_Day"]);
				$_POST['post_date_randomization_from'] = $post_date_randomization_from;
				$_POST['post_date_randomization_to'] = $post_date_randomization_to;

				if (intval($_POST["post_date_randomization_from_Year"]) < 1 || intval($_POST["post_date_randomization_from_Month"]) < 1 || intval($_POST["post_date_randomization_from_Day"]) < 1)
				{
					validate_field('empty', '', $lang['videos']['import_field_post_date']);
				} elseif (intval($_POST["post_date_randomization_to_Year"]) < 1 || intval($_POST["post_date_randomization_to_Month"]) < 1 || intval($_POST["post_date_randomization_to_Day"]) < 1)
				{
					validate_field('empty', '', $lang['videos']['import_field_post_date']);
				} elseif (strtotime($post_date_randomization_from) > strtotime($post_date_randomization_to))
				{
					$errors[] = get_aa_error('invalid_date_range', $lang['videos']['import_field_post_date']);
				}
			} else
			{
				if (validate_field('empty_int_ext', $_POST['relative_post_date_randomization_from'], $lang['videos']['import_field_post_date']))
				{
					if (validate_field('empty_int_ext', $_POST['relative_post_date_randomization_to'], $lang['videos']['import_field_post_date']))
					{
						$post_date_randomization_from = intval($_POST['relative_post_date_randomization_from']);
						$post_date_randomization_to = intval($_POST['relative_post_date_randomization_to']);
						if ($post_date_randomization_to < $post_date_randomization_from)
						{
							$errors[] = get_aa_error('invalid_int_range', $lang['videos']['import_field_post_date']);
						}
					}
				}
			}
		} elseif ($is_post_date_randomization_days == 1)
		{
			validate_field('empty_int', $_POST['post_date_randomization_days'], $lang['videos']['import_field_post_date']);
		}
	}

	if ($_POST["file_hash"]<>'' || $_POST["data"]<>'')
	{
		if ($_POST['data']<>'')
		{
			$import_data=$_POST['data'];
		} else {
			if (preg_match('/^([0-9A-Za-z]{32})$/',$_POST['file_hash'])) {
				$import_data=file_get_contents("$config[temporary_path]/$_POST[file_hash].tmp");
			}
		}

		if ($_POST['separator']=='\n' || $_POST['separator']=='\r\n')
		{
			if ($_POST['separator']=='\n' && count(explode("\r\n",$import_data))>count(explode("\n",$import_data)))
			{
				$separator="\r\n";
			} elseif ($_POST['separator']=='\r\n' && count(explode("\n",$import_data))>count(explode("\r\n",$import_data)))
			{
				$separator="\n";
			}
			$separator=str_replace("\\r","\r",$separator);
			$separator=str_replace("\\n","\n",$separator);
			$_POST['separator_modified']=$separator;
		}

		if ($_POST['line_separator']=='\n' || $_POST['line_separator']=='\r\n')
		{
			if ($_POST['line_separator']=='\n' && count(explode("\r\n",$import_data))>count(explode("\n",$import_data)))
			{
				$line_separator="\r\n";
			} elseif ($_POST['line_separator']=='\r\n' && count(explode("\n",$import_data))>count(explode("\r\n",$import_data)))
			{
				$line_separator="\n";
			}
			$line_separator=str_replace("\\r","\r",$line_separator);
			$line_separator=str_replace("\\n","\n",$line_separator);
			$_POST['line_separator_modified']=$line_separator;
		}

		if ($is_fields_selected>0)
		{
			$temp=explode($line_separator,$import_data);
			$lines_with_error=null;
			$line=0;
			foreach ($temp as $res)
			{
				$line++;
				if (trim($res)=='') {continue;}
				if (function_exists('str_getcsv') && strlen($separator)==1)
				{
					$temp_line=str_getcsv($res,$separator);
				} else {
					$temp_line=explode($separator,$res);
				}
				if (count($temp_line)<>$fields_selected_amount)
				{
				   $lines_with_error[]=$line;
				}
			}
			if (is_array($lines_with_error))
			{
				$errors[]=get_aa_error('import_fields_in_line',implode(", ",$lines_with_error));
			}
		}
	}

	if (!is_array($errors))
	{
		if ($_POST['content_source'] != '')
		{
			$_POST['content_source_id'] = mr2number(sql_pr("select content_source_id from $config[tables_prefix]content_sources where title=?", $_POST['content_source']));
		}

		$rnd=mt_rand(10000000,99999999);
		for ($i=0;$i<999;$i++)
		{
			if (mr2number(sql_pr("select count(*) from $config[tables_prefix]background_imports where import_id=?",$rnd))>0)
			{
				$rnd=mt_rand(10000000,99999999);
			} else
			{
				break;
			}
		}

		$_POST['import_data']=$import_data;

		file_put_contents("$config[temporary_path]/import-$rnd.dat",serialize($_POST),LOCK_EX);

		$lang=$_SESSION['userdata']['lang'];
		$admin_id=$_SESSION['userdata']['user_id'];
		exec("$config[php_path] $config[project_path]/admin/background_import.php $rnd validation $lang $admin_id > /dev/null 2>&1 &");
		return_ajax_success("$page_name?action=progress&amp;import_id=$rnd&amp;rand=\${rand}",2);
	} else {
		return_ajax_errors($errors);
	}
}

if (isset($_POST['save_default']) && intval($_POST['import_id']) > 0)
{
	$import_id = intval($_POST['import_id']);
	$admin_id = intval($_SESSION['userdata']['user_id']);

	$import_task = unserialize(file_get_contents("$config[temporary_path]/import-$import_id.dat"));

	$line_separator = $import_task['line_separator_modified'];
	if ($import_task['line_separator'] == '\r\n')
	{
		$line_separator = "\n";
	}

	$lines_counter = 0;
	$thread_id = 0;
	$lines = explode($line_separator, $import_task['import_data']);
	foreach ($lines as $line)
	{
		$lines_counter++;

		if (trim($line) == '' || in_array($lines_counter, $import_task['lines_with_errors']))
		{
			continue;
		}

		$thread_id++;
		if ($thread_id > intval($import_task['threads']))
		{
			$thread_id = 1;
		}
		sql_pr("insert into $config[tables_prefix]background_imports_data set import_id=?, line_id=?, status_id=0, thread_id=?, data=?",
			$import_id, $lines_counter, $thread_id, $line
		);
	}

	unset($import_task['data'], $import_task['import_data'], $import_task['import_result'], $import_task['lines_with_errors']);

	$task_id = sql_insert("insert into $config[tables_prefix]background_tasks set status_id=0, type_id=50, added_date=?", date("Y-m-d H:i:s"));
	sql_pr("insert into $config[tables_prefix]background_imports set import_id=?, task_id=?, admin_id=?, status_id=0, type_id=?, threads=?, options=?, added_date=?",
			$import_id, $task_id, $admin_id, $import_task['import_mode'] == 1 ? 3 : 1, intval($import_task['threads']), serialize($import_task), date("Y-m-d H:i:s")
	);

	unlink("$config[temporary_path]/import-$import_id.dat");

	if ($import_task['import_mode'] == 1)
	{
		return_ajax_success("$page_name?action=progress2&amp;import_id=$import_id&amp;rand=\${rand}",2);
	} else
	{
		return_ajax_success("videos.php");
	}
}

if (isset($_POST['back_import']) && intval($_POST['import_id']) > 0)
{
	$import_id = intval($_POST['import_id']);
	return_ajax_success("$page_name?action=back_import&amp;import_id=$import_id");
}

if ($_GET['action'] == 'back_import')
{
	$import_id = intval($_GET['import_id']);
	if (is_file("$config[temporary_path]/import-$import_id.dat"))
	{
		$_POST = @unserialize(file_get_contents("$config[temporary_path]/import-$import_id.dat"));
	}
}

if ($_GET['action'] == 'import_start' && intval($_GET['import_id']) > 0)
{
	$import_id = intval($_GET['import_id']);
	if (is_file("$config[temporary_path]/import-$import_id.dat"))
	{
		$_POST = @unserialize(file_get_contents("$config[temporary_path]/import-$import_id.dat"));

		$_POST['import_stats'] = [
				'total_items' => $_POST['total_lines'] - $_POST['empty_lines'],
				'empty_lines' => $_POST['empty_lines'],
				'errors' => count($_POST['lines_with_errors']),
				'ok_items' => $_POST['total_lines'] - $_POST['empty_lines'] - count($_POST['lines_with_errors'])
		];

		$message_groups = [];
		$message_types = ['errors', 'warnings', 'info'];
		foreach ($_POST['import_result'] as $line_number => $summary)
		{
			foreach ($message_types as $message_type)
			{
				if (is_array($summary[$message_type]))
				{
					foreach ($summary[$message_type] as $message)
					{
						$message['line'] = $line_number;
						$message['type'] = $message_type;
						$message_groups[$message['group'] ?: ''][] = $message;
					}
				}
			}
		}
		uksort($message_groups, static function($a, $b)
		{
			$a_sort = 100;
			switch ($a)
			{
				case 'required':
				case 'update':
				case 'invalid':
					$a_sort = 1;
					break;
				case 'grabbers':
					$a_sort = 2;
					break;
				case 'duplicates':
				case 'object_creation_not_allowed':
					$a_sort = 3;
					break;
				case 'object_creation_ignored':
				case 'filters':
					$a_sort = 4;
					break;
			}

			$b_sort = 100;
			switch ($b)
			{
				case 'required':
				case 'update':
				case 'invalid':
					$b_sort = 1;
					break;
				case 'grabbers':
					$b_sort = 2;
					break;
				case 'duplicates':
				case 'object_creation_not_allowed':
					$b_sort = 3;
					break;
				case 'object_creation_ignored':
				case 'filters':
					$b_sort = 4;
					break;
			}
			return $a_sort - $b_sort;
		});
		$_POST['import_result'] = $message_groups;
	}
}

if ($_POST['content_source_id'] > 0 && $_POST['content_source'] == '')
{
	$_POST['content_source'] = mr2string(sql_pr("select title from $config[tables_prefix]content_sources where content_source_id=?", $_POST['content_source_id']));
	if ($_POST['content_source'] == '')
	{
		$_POST['content_source'] = $lang['common']['undefined'];
	}
}

if ($_POST['users']=='')
{
	$_POST['users']=$options['DEFAULT_USER_IN_ADMIN_ADD_VIDEO'];
}

if ($_POST['post_date_randomization_days']=='')
{
	$_POST['post_date_randomization_days']=1;
}

if ($_POST['post_time_randomization_from']=='')
{
	$_POST['post_time_randomization_from']='00:00';
}
if ($_POST['post_time_randomization_to']=='')
{
	$_POST['post_time_randomization_to']='23:59';
}

if ($_POST['status_after_import_id']=='')
{
	if ($options['DEFAULT_STATUS_IN_ADMIN_ADD_VIDEO']==0)
	{
		$_POST['status_after_import_id']=1;
	}
}

$smarty=new mysmarty();
$smarty->assign('left_menu','menu_videos.tpl');
$smarty->assign('options',$options);
$smarty->assign('import_id',$import_id);
$smarty->assign('list_formats_videos',$list_formats_videos);
$smarty->assign('list_presets',$VIDEOS_IMPORT_PRESETS);
$smarty->assign('list_languages',mr2array(sql("select * from $config[tables_prefix]languages order by title asc")));
$smarty->assign('list_categories_groups',mr2array(sql("select * from $config[tables_prefix]categories_groups order by title asc")));
$smarty->assign('list_flags_admins', mr2array(sql("select * from $config[tables_prefix]flags where group_id=1 and is_admin_flag=1 order by title asc")));

$smarty->assign('lang',$lang);
$smarty->assign('config',$config);
$smarty->assign('page_name',$page_name);
$smarty->assign('list_messages',$list_messages);
$smarty->assign('table_key_name',$table_key_name);
$smarty->assign('template',str_replace(".php",".tpl",$page_name));

if ($import_id > 0 && is_array($_POST['import_result']))
{
	$smarty->assign('page_title', $lang['videos']['import_header_preview']);
} else
{
	$smarty->assign('page_title', $lang['videos']['import_header_import']);
}

$content_scheduler_days=intval($_SESSION['userdata']['content_scheduler_days']);
if ($content_scheduler_days > 0)
{
	$where_content_scheduler_days='';
	$sorting_content_scheduler_days='desc';
	if (intval($_SESSION['userdata']['content_scheduler_days_option'])==1)
	{
		$now_date = date("Y-m-d 00:00:00");
		$where_content_scheduler_days=" and post_date>'$now_date'";
		$sorting_content_scheduler_days='asc';
	}
	$smarty->assign('list_updates',mr2array(sql("select * from (select STR_TO_DATE(post_date, '%Y-%m-%d') as post_date, count(STR_TO_DATE(post_date, '%Y-%m-%d')) as updates from $config[tables_prefix]videos where status_id=1 and relative_post_date=0 $where_content_scheduler_days group by STR_TO_DATE(post_date, '%Y-%m-%d') order by post_date $sorting_content_scheduler_days limit $content_scheduler_days) X order by post_date desc")));
}

$smarty->display("layout.tpl");
