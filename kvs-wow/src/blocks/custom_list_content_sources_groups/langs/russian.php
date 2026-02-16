<?php
/* Developed by Kernel Team.
   http://kernel-team.com
*/

// =====================================================================================================================
// custom_list_content_sources_groups messages
// =====================================================================================================================

$lang['custom_list_content_sources_groups']['groups']['pagination']            = $lang['website_ui']['block_group_default_pagination'];
$lang['custom_list_content_sources_groups']['groups']['sorting']               = $lang['website_ui']['block_group_default_sorting'];
$lang['custom_list_content_sources_groups']['groups']['static_filters']        = $lang['website_ui']['block_group_default_static_filters'];
$lang['custom_list_content_sources_groups']['groups']['pull_content_sources']  = "Выборка контент провайдеров для каждой группы контент провайдеров";
$lang['custom_list_content_sources_groups']['groups']['search']           = "Текстовый поиск контент групп провайдеров";


$lang['custom_list_content_sources_groups']['params']['items_per_page']                = $lang['website_ui']['parameter_default_items_per_page'];
$lang['custom_list_content_sources_groups']['params']['links_per_page']                = $lang['website_ui']['parameter_default_links_per_page'];
$lang['custom_list_content_sources_groups']['params']['var_from']                      = $lang['website_ui']['parameter_default_var_from'];
$lang['custom_list_content_sources_groups']['params']['var_items_per_page']            = $lang['website_ui']['parameter_default_var_items_per_page'];
$lang['custom_list_content_sources_groups']['params']['sort_by']                       = $lang['website_ui']['parameter_default_sort_by'];
$lang['custom_list_content_sources_groups']['params']['var_sort_by']                   = $lang['website_ui']['parameter_default_var_sort_by'];
$lang['custom_list_content_sources_groups']['params']['show_only_with_cs']             = "Позволяет выводить только группы, в которых есть контент провайдеры.";
$lang['custom_list_content_sources_groups']['params']['show_only_with_description']    = "Позволяет выводить только группы, у которых задано не пустое описание.";
$lang['custom_list_content_sources_groups']['params']['pull_content_sources']          = "Включает возможность выборки списка контент провайдеров для каждой группы. Количество и сортировка списка контент провайдеров настраивается отдельными параметрами блока. Включение этой опции заметно ухудшает производительность блока.";
$lang['custom_list_content_sources_groups']['params']['pull_content_sources_count']    = "Указывает кол-во контент провайдеров, которое выбирается для каждой группы.";
$lang['custom_list_content_sources_groups']['params']['pull_content_sources_sort_by']  = "Указывает сортировку контент провайдеров, которые выбираются для каждой группы.";

$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['sort_id']                   = "ID сортировки";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['title']                     = "Название";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['today_videos']              = "Кол-во видео сегодня";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['total_videos']              = "Кол-во видео всего";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['today_albums']              = "Кол-во альбомов сегодня";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['total_albums']              = "Кол-во альбомов всего";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['avg_videos_rating']         = "Средний рейтинг видео";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['avg_videos_popularity']     = "Средняя популярность видео";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['avg_albums_rating']         = "Средний рейтинг альбомов";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['avg_albums_popularity']     = "Средняя популярность альбомов";
$lang['custom_list_content_sources_groups']['values']['pull_content_sources_sort_by']['rand()']                    = "Случайно";
$lang['custom_list_content_sources_groups']['values']['sort_by']['content_source_group_id']                        = "ID группы контент провайдеров";
$lang['custom_list_content_sources_groups']['values']['sort_by']['sort_id']                                        = "ID сортировки";
$lang['custom_list_content_sources_groups']['values']['sort_by']['title']                                          = "Название";
$lang['custom_list_content_sources_groups']['values']['sort_by']['dir']                                            = "Директория";
$lang['custom_list_content_sources_groups']['values']['sort_by']['total_content_sources']                          = "Кол-во контент провайдеров";
$lang['custom_list_content_sources_groups']['values']['sort_by']['total_videos']                                   = "Кол-во видео";
$lang['custom_list_content_sources_groups']['values']['sort_by']['total_albums']                                   = "Кол-во альбомов";
$lang['custom_list_content_sources_groups']['values']['sort_by']['rand()']                                         = "Случайно";
$lang['custom_list_content_sources_groups']['params']['var_search']                       = "Параметр URL-а, в котором передается поисковая строка. Позволяет выводить только группы контент провайдеров, которые соответствуют поисковой строке.";
$lang['custom_list_content_sources_groups']['params']['search_method']                    = "Устанавливает метод поиска.";
$lang['custom_list_content_sources_groups']['params']['search_scope']                     = "Указывает, по каким полям должен идти поиск.";
$lang['custom_list_content_sources_groups']['params']['search_redirect_enabled']          = "Включает редирект на страницу группы контент провайдера, если результаты поиска содержат только 1 контент провайдера.";
$lang['custom_list_content_sources_groups']['params']['search_redirect_pattern']          = "Паттерн страницы группы контент провайдера, на которую нужно перенаправлять пользователя, если результаты поиска содержат только 1 группа контент провайдера (в этом случае пользователь будет мгновенно перенаправлен на страницу этого контент провайдера). Паттерн должен содержать как минимум один из токенов: [kt|b]%ID%[/kt|b] и / или [kt|b]%DIR%[/kt|b].";
$lang['custom_list_content_sources_groups']['values']['search_method']['1']                           = "Полное совпадение с запросом";
$lang['custom_list_content_sources_groups']['values']['search_method']['2']                           = "Совпадение с элементами запроса";
$lang['custom_list_content_sources_groups']['values']['search_scope']['0']                            = "Название и описание";
$lang['custom_list_content_sources_groups']['values']['search_scope']['1']                            = "Только название";

$lang['custom_list_content_sources_groups']['block_short_desc'] = "Выводит список групп контент провайдеров с заданными опциями";

$lang['custom_list_content_sources_groups']['block_desc'] = "
	Блок предназначен для отображения списка групп контент провайдеров с различными опциями сортировки и фильтрации.
	Является стандартным блоком листинга, для которого можно включить пагинацию.
	[kt|br][kt|br]

	{$lang['website_ui']['block_desc_default_static_filters']}
	[kt|br][kt|br]

	{$lang['website_ui']['block_desc_default_subselects']}
	[kt|br][kt|br]

	{$lang['website_ui']['block_desc_default_text_search']}
	[kt|br][kt|br]

	{$lang['website_ui']['block_desc_default_caching_default']}
";

$lang['custom_list_content_sources_groups']['block_examples'] = "
	[kt|b]Показать все группы контент провайдеров по алфавиту[/kt|b]
	[kt|br][kt|br]

	Параметры блока:[kt|br]
	[kt|code]
	- items_per_page = 0[kt|br]
	- sort_by = title asc[kt|br]
	[/kt|code]
	[kt|br][kt|br]

	Ссылка на страницу:[kt|br]
	[kt|code]
	{$config['project_url']}/page.php
	[/kt|code]
	[kt|br][kt|br]

	[kt|b]Показать только группы контент провайдеров с контент провайдерами, по 10 на страницу и сортировкой по кол-ву контент провайдеров в них[/kt|b]
	[kt|br][kt|br]

	Параметры блока:[kt|br]
	[kt|code]
	- items_per_page = 10[kt|br]
	- var_from = from[kt|br]
	- sort_by = content_sources desc[kt|br]
	- show_only_with_cs[kt|br]
	[/kt|code]
	[kt|br][kt|br]

	Ссылка на страницу:[kt|br]
	[kt|code]
	{$config['project_url']}/page.php
	[/kt|code]
";
