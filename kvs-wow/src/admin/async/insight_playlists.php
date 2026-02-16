<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/
require_once '../include/setup.php';
require_once '../include/setup_smarty.php';
require_once '../include/functions_base.php';
require_once '../include/functions.php';
require_once '../include/check_access.php';

header('Content-Type: text/xml; charset=utf-8');

$statuses = [
		[
				'id' => '',
				'title' => $lang['common']['insight_status_all'],
		],
		[
				'id' => '1',
				'title' => $lang['common']['insight_status_active'],
		],
		[
				'id' => '0',
				'title' => $lang['common']['insight_status_disabled'],
		]
];

$selected_status = $_SESSION['save']['insight_playlists.php']['status'];
if (isset($_REQUEST['status']))
{
	$selected_status = $_REQUEST['status'];
	$_SESSION['save']['insight_playlists.php']['status'] = $selected_status;
}

$where_status = '1=1';
if ($selected_status == '0')
{
	$where_status = "$config[tables_prefix_multi]playlists.status_id=0";
} elseif ($selected_status == '1')
{
	$where_status = "$config[tables_prefix_multi]playlists.status_id=1";
}

if (isset($_REQUEST['full_list']))
{
	$smarty = new mysmarty();
	$smarty->assign('lang', $lang);
	$smarty->assign('data', mr2array(sql("select playlist_id as id, title, status_id from $config[tables_prefix]playlists where $where_status order by title asc")));

	header("Content-Type: text/html; charset=utf-8");

	$smarty->assign('statuses', $statuses);
	$smarty->assign('selected_status', $selected_status);
	$smarty->display("insight_list.tpl");
} else
{
	$result_for = $_REQUEST['for'];
	$result_for = str_replace(['&', '>', '<'], ['&amp;', '&gt;', '&lt;'], $result_for);
	if (strlen($_REQUEST['for']) > 1)
	{
		echo "<insight for=\"$result_for\">\n";
		$q = sql_escape($_REQUEST['for']);
		$data = mr2array(sql("select playlist_id, title from $config[tables_prefix]playlists where title like '%$q%' or playlist_id like '%$q%' order by title asc"));
		foreach ($data as $playlist)
		{
			$id = $playlist['playlist_id'];
			$title = str_replace(['&', '>', '<'], ['&amp;', '&gt;', '&lt;'], $playlist['title']);
			echo "<value id=\"$id\">$id / $title</value>\n";
		}
		echo "</insight>";
	} else
	{
		echo "<insight for=\"$result_for\"></insight>";
	}
}
