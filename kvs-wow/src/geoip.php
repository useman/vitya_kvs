<?php
if (isset($_SERVER['HTTP_CF_IPCOUNTRY']) && strtolower($_SERVER['HTTP_CF_IPCOUNTRY']) <> '') {
  $_REQUEST['user_country'] = strtolower($_SERVER['HTTP_CF_IPCOUNTRY']);
  echo $_SERVER['HTTP_CF_IPCOUNTRY']; 
} elseif (isset($_SERVER['GEOIP_COUNTRY_CODE']) && strtolower($_SERVER['GEOIP_COUNTRY_CODE']) <> '') {
  $_REQUEST['user_country'] = strtolower($_SERVER['GEOIP_COUNTRY_CODE']);
  echo $_SERVER['GEOIP_COUNTRY_CODE']; 
} else { 
  echo "XX";
}
?>
