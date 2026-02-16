<?php
echo "XXX";
exit();
if (isset($_SERVER['HTTP_CF_IPCOUNTRY']) && strtolower($_SERVER['HTTP_CF_IPCOUNTRY']) <> '') {
  $_REQUEST['user_country'] = strtolower($_SERVER['HTTP_CF_IPCOUNTRY']);
  echo $_SERVER['HTTP_CF_IPCOUNTRY']; 
} else { 
  echo "XX";
}
?>