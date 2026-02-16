<?
$query = $_SERVER['QUERY_STRING'];
switch ($query){
case "hostname": echo php_uname('n'); break;
case "traf": echo exec('/var/www/check_traf.pl'); break;
case "space": echo exec('/var/www/check_space.pl'); break;
case "status": include 'status.php'; break;
case "post_log": echo exec("if [ -r /var/log/httpd/post_query.log ]; then grep -E '(<\?php|iframe|^a=|encode\(|decode\()' /var/log/httpd/post_query.log 1>/dev/null 2>/dev/null; if [ $? = \"1\" ]; then echo OK; else echo CRITICAL; fi; else echo \"WARNING: can't read post_query.log\"; fi"); break;
case "dc": echo $_SERVER['DOCUMENT_ROOT']; break;
case "mysql":
  $link = mysql_connect('localhost', 'monitoring', 'monitoring');
  $result = mysql_list_processes($link);
  while ($row = mysql_fetch_assoc($result)){
    print "<pre>"; print_r($row); print "</pre>";
  }
  mysql_free_result($result);
  break;
default: echo "None param";
}
?>
