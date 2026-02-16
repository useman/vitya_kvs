<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/

$lang['plugins']['neuroscore']['title']          = "Neuroscore";
$lang['plugins']['neuroscore']['description']    = "Integrates AI technology into KVS.";
$lang['plugins']['neuroscore']['long_desc']      = "
		Neuroscore provides API for using neural networks for different classification tasks. Create an account at 
		https://neuroscore.ai and specify your API key to get benefits from using modern AI technologies in your 
		project.
		[kt|br][kt|br]
		This plugin works asyncronously. It submits tasks to Neuroscore and checks if Neuroscore has processed them 
		every 5 minutes. Video data is updated only after Neuroscore has fully completed task execution.
";
$lang['permissions']['plugins|neuroscore']   = $lang['plugins']['neuroscore']['title'];

$lang['plugins']['neuroscore']['divider_general']                           = "Neuroscore API settings";
$lang['plugins']['neuroscore']['divider_score']                             = "Neuroscore screenshot scoring";
$lang['plugins']['neuroscore']['divider_score_hint']                        = "Uses neural network to identify best screenshots. Typical usage scenario is to auto-create 10-20 screenshots in KVS and send them for analysis to Neuroscore to identify the best one, or several best screenshots that will further be rotated by KVS screenshot rotator to identify the most clickable screenshot that will be set as main.";
$lang['plugins']['neuroscore']['field_api_key']                             = "API key";
$lang['plugins']['neuroscore']['field_api_key_hint']                        = "register at https://neuroscore.ai to get your API key";
$lang['plugins']['neuroscore']['field_balance']                             = "Your balance";
$lang['plugins']['neuroscore']['field_on_empty_balance']                    = "On insufficient balance";
$lang['plugins']['neuroscore']['field_on_empty_balance_schedule']           = "Schedule all tasks to wait for balance refill";
$lang['plugins']['neuroscore']['field_on_empty_balance_ignore']             = "Ignore all tasks that happen during zero balance";
$lang['plugins']['neuroscore']['field_on_empty_balance_hint']               = "choose to schedule tasks, if you want KVS to run them all after your balance is refilled";
$lang['plugins']['neuroscore']['field_enable_debug']                        = "Enable debug";
$lang['plugins']['neuroscore']['field_enable_debug_enabled']                = "enabled";
$lang['plugins']['neuroscore']['field_enable_debug_log']                    = "debug log";
$lang['plugins']['neuroscore']['field_enable_debug_hint']                   = "enable logging of all API requests";
$lang['plugins']['neuroscore']['field_score_enable']                        = "Enable screenshot scoring";
$lang['plugins']['neuroscore']['field_score_enable_enabled']                = "enabled";
$lang['plugins']['neuroscore']['field_score_enable_hint']                   = "you can see scoring task information in the log of every video (Videos -> View video log)";
$lang['plugins']['neuroscore']['field_score_screenshot_type']               = "Apply to screenshots";
$lang['plugins']['neuroscore']['field_score_screenshot_type_all']           = "Videos with both auto-created and manually uploaded screenshots";
$lang['plugins']['neuroscore']['field_score_screenshot_type_auto']          = "Ignore videos with manually uploaded screenshots";
$lang['plugins']['neuroscore']['field_score_screenshot_type_hint']          = "indicates whether videos with manually uploaded screenshots should also be sent to Neuroscore";
$lang['plugins']['neuroscore']['field_score_screenshot_max_count']          = "Max screenshots to score";
$lang['plugins']['neuroscore']['field_score_screenshot_max_count_hint']     = "specify the maximum limit of screenshots per video to send for scoring, so that if video contains more screenshots than that, KVS will send only the first N screenshots [kt|br] leave empty if you want ALL screenshots to be scored in all cases";
$lang['plugins']['neuroscore']['field_score_screenshot_retain']             = "After scoring";
$lang['plugins']['neuroscore']['field_score_screenshot_retain_all']         = "Change main screenshot only, do not delete anything";
$lang['plugins']['neuroscore']['field_score_screenshot_retain_all_hint']    = "KVS admin panel will provide information about screenshot scores for your review";
$lang['plugins']['neuroscore']['field_score_screenshot_retain_count']       = "Retain N best screenshots, change main and delete the rest";
$lang['plugins']['neuroscore']['field_score_screenshot_retain_count_hint']  = "specify the number of best screenshots you want to retain after their scoring; the rest of bad screenshots will be automatically deleted";
$lang['plugins']['neuroscore']['field_apply_to']                            = "Use for";
$lang['plugins']['neuroscore']['field_apply_to_list']['admins']             = "New videos added manually by admins";
$lang['plugins']['neuroscore']['field_apply_to_list']['import']             = "New videos imported by admins";
$lang['plugins']['neuroscore']['field_apply_to_list']['feeds']              = "New videos imported by feeds";
$lang['plugins']['neuroscore']['field_apply_to_list']['grabbers']           = "New videos imported by grabbers";
$lang['plugins']['neuroscore']['field_apply_to_list']['ftp']                = "New videos imported via FTP content upload plugin";
$lang['plugins']['neuroscore']['field_apply_to_list']['site']               = "New videos added by site users";
$lang['plugins']['neuroscore']['field_apply_to_list']['manual']             = "Manual execution for existing videos";
$lang['plugins']['neuroscore']['field_apply_to_list']['manual_hint']        = "manual execution can be run from mass edit GUI and can be used for testing purposes";
$lang['plugins']['neuroscore']['field_apply_to_feeds_all']                  = "All importing feeds";
$lang['plugins']['neuroscore']['field_apply_to_feeds_selected']             = "Only selected feeds";
$lang['plugins']['neuroscore']['field_apply_to_feeds_feed']                 = "Feed [kt|b]%1%[/kt|b]";
$lang['plugins']['neuroscore']['btn_save']                                  = "Save";
$lang['plugins']['neuroscore']['error_invalid_api_response_code']           = "Wrong API key or failed to access Neuroscore API";
$lang['plugins']['neuroscore']['error_invalid_api_response_format']         = "Wrong API response format";
$lang['plugins']['neuroscore']['notification_debug']                        = "Neuroscore plugin has debug mode enabled.";
$lang['plugins']['neuroscore']['notification_balance']                      = "Neuroscore balance is less than $2.";