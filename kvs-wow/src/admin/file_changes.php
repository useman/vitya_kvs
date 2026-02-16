<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/
require_once 'include/setup.php';
require_once 'include/setup_smarty.php';
require_once 'include/functions_base.php';
require_once 'include/functions_admin.php';
require_once 'include/functions.php';
require_once 'include/check_access.php';

$table_name = "$config[tables_prefix_multi]file_history";

$total_num = mr2number(sql("select count(distinct path) from $table_name where is_modified=1"));
$data = mr2array(sql("select path, max(change_id) as change_id, max(added_date) as added_date from $table_name where is_modified=1 group by path order by added_date desc"));

foreach ($data as $k => $item)
{
	if (strpos($item['path'], '/template/') === 0)
	{
		$data[$k]['description'] = $lang['settings']['file_changes_col_description_template'];
	} elseif (strpos($item['path'], '/admin/data/advertisements/') === 0)
	{
		$data[$k]['description'] = $lang['settings']['file_changes_col_description_advertising'];
	} elseif (strpos($item['path'], '/.htaccess') === 0)
	{
		$data[$k]['description'] = $lang['settings']['file_changes_col_description_htaccess1'];
	} elseif (strpos($item['path'], '/.htaccess') !== false)
	{
		$data[$k]['description'] = $lang['settings']['file_changes_col_description_htaccess2'];
	} elseif (substr($item['path'], -4) == '.php')
	{
		$data[$k]['description'] = $lang['settings']['file_changes_col_description_engine_file'];
	} else
	{
		$data[$k]['description'] = $lang['settings']['file_changes_col_description_static_file'];
	}
}

if ($_POST['action'] == 'approve')
{
	$change_id_str = implode(',', array_map('intval', $_POST['approve']));
	if ($change_id_str)
	{
		sql_pr("update $config[tables_prefix_multi]file_history fh1 inner join (select path from $config[tables_prefix_multi]file_history where change_id in ($change_id_str)) fh2 using (path) set fh1.is_modified=0");
	}
	add_admin_notification('administration.file_changes.unexpected_changes', mr2number(sql_pr("select is_modified from $config[tables_prefix_multi]file_history where is_modified=1 limit 1")));
	return_ajax_success($page_name);
}

$smarty = new mysmarty();
$smarty->assign('left_menu', 'menu_administration.tpl');

$smarty->assign('data', $data);
$smarty->assign('lang', $lang);
$smarty->assign('config', $config);
$smarty->assign('page_name', $page_name);
$smarty->assign('list_messages', $list_messages);
$smarty->assign('table_key_name', $table_key_name);
$smarty->assign('total_num', $total_num);
$smarty->assign('template', str_replace(".php", ".tpl", $page_name));

$smarty->assign('page_title', $lang['settings']['file_changes_header']);

$smarty->display("layout.tpl");
