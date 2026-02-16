<!DOCTYPE html>
<html lang="{{$config.locale|default:$lang.header.default_lang}}">
<head>
	{{$preload_list_result|smarty:nodefaults}}
	<title>{{$page_title|mb_ucfirst|default:$lang.html.default_title}}</title>
	<meta name="msvalidate.01" content="09AFCD79C222B2939111BC3D719DAE2E" />
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
	<meta name="description" content="{{$page_description|mb_ucfirst|default:$lang.html.default_description}}"/>
	<meta name="keywords" content="{{$page_keywords|trim:" ,"|replace:", ,":","|replace:",,":","|default:$lang.html.default_keywords}}"/>
	{{* <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=0"/> *}}
	<meta name="viewport" content="width=device-width, initial-scale=1">

	<link rel="icon" href="{{$config.project_url}}/favicon.ico?v=1" type="image/x-icon"/>
	<link rel="shortcut icon" href="{{$config.project_url}}/favicon.ico?v=1" type="image/x-icon"/>
	<link rel="icon" type="image/png" sizes="32x32" href="{{$config.project_url}}/img/favicon/favicon-32x32.png?v=1">
	<link rel="icon" type="image/png" sizes="16x16" href="{{$config.project_url}}/img/favicon/favicon-16x16.png?v=1">
	<link rel="manifest" href="{{$config.project_url}}/img/favicon/site.webmanifest?v=1">
	<link rel="mask-icon" href="{{$config.project_url}}/img/favicon/safari-pinned-tab.svg?v=1" color="#101214">
	<meta name="msapplication-TileColor" content="#101214" id="theme_color1">
	<meta name="theme-color" id="theme_color" content="#101214">
	{{foreach from=$lang.lang.code item="item"}}
		{{if $item=='en'}}
			{{assign var="url_lang" value="`$config.project_url2`"}}
			{{if $config.locale!=''}}
				{{assign var="url_request" value=$smarty.server.REQUEST_URI|substr:3}}
			{{else}}
				{{assign var="url_request" value=$smarty.server.REQUEST_URI}}
			{{/if}}
		{{else}}
			{{if $config.locale!=''}}
				{{assign var="url_lang" value="`$config.project_url2`/`$item`/"}}
				{{assign var="url_request" value=$smarty.server.REQUEST_URI|substr:4}}
			{{else}}
				{{assign var="url_lang" value="`$config.project_url2`/`$item`"}}
				{{assign var="url_request" value=$smarty.server.REQUEST_URI}}
			{{/if}}
		{{/if}}
		{{if $item!='en'}}
			<link rel="alternate" hreflang="{{$item|replace:"en":"en"|replace:"zh":"zh"}}" href="{{$url_lang}}{{$url_request}}" />
		{{else}}
			<link rel="alternate" hreflang="x-default" href="{{$url_lang}}{{$url_request}}" />
		{{/if}}
	{{/foreach}}
	<link rel="preload" as="script" href="{{$config.statics_url}}/js/main.deps.1.js?v=8.3" />
	<link rel="preload" as="script" href="{{$config.statics_url}}/js/main.deps.2.js?v=8.2" />
	<link rel="preload" as="script" href="{{$config.statics_url}}/js/main.deps.3.js?v=8.2" />
	<link rel="preload" as="script" href="{{$config.statics_url}}/js/main.deps.4.js?v=8.2" />
	<link rel="preload" as="style" href="{{$config.statics_url}}/styles/jquery.fancybox-metal.css?v=8.3" />
	{{$preload_image|smarty:nodefaults}}

	<script>
		var pageContext = {
			{{if $config.disable_stats=='true'}}disableStats: true,{{/if}}
			{{if $smarty.session.user_id>0}}userId: '{{$smarty.session.user_id}}',{{/if}}
			{{if $storage.video_view_video_view.video_id>0}}videoId: '{{$storage.video_view_video_view.video_id}}',{{/if}}
			{{if $storage.album_view_album_view.album_id>0}}albumId: '{{$storage.album_view_album_view.album_id}}',{{/if}}
			loginUrl: '{{$lang.urls.login_required}}',
			animation: '{{$lang.animation}}',
			langUrls: '{{$lang.urls|@json_encode}}'
		};
	</script>

	{{if $page_rss!=''}}
		<link href="{{$page_rss}}" rel="alternate" type="application/rss+xml"/>
	{{/if}}
	{{if $page_canonical!=''}}
		<link href="{{$page_canonical}}" rel="canonical"/>
		<meta property="og:url" content="{{$page_canonical}}"/>
	{{/if}}

	{{if $page_og_title!=''}}
		<meta property="og:title" content="{{$page_og_title|mb_ucfirst}}"/>
	{{else}}
		<meta property="og:title" content="{{$page_title|mb_ucfirst|default:$lang.html.default_title}}"/>
	{{/if}}
	{{if $page_og_image!=''}}
		<meta property="og:image" content="{{$page_og_image}}"/>
	{{else}}
		<meta property="og:image" content="{{$config.project_url2}}/img/favicon/apple-touch-icon.png"/>
	{{/if}}
	{{if $page_og_description!=''}}
		<meta property="og:description" content="{{$page_og_description|mb_ucfirst}}"/>
	{{else}}
		<meta property="og:description" content="{{$page_description|mb_ucfirst|default:$lang.html.default_description}}"/>
	{{/if}}

	{{if $page_id=='index'}}
		<script type="application/ld+json">
			{
				"@context": "https://schema.org",
				"@type": "SiteNavigationElement",
				"name": [
					{{assign var='sponsors_groups_ids' value=','|explode:"`$lang.sponsors_groups.top_menu_ids`"}}
					{{foreach item=item from=$sponsors_groups_ids name="data"}}
						{{query_kvs select="single" table="`$config.tables_prefix`content_sources_groups" assign="source_group" where_content_source_group_id="`$item`"}}
						{{if $source_group.title!=''}}
							"{{$source_group.title}}"{{if !$smarty.foreach.data.last}}, {{/if}}
						{{/if}}
					{{/foreach}}
				],
				"url": [
					{{assign var='sponsors_groups_ids' value=','|explode:"`$lang.sponsors_groups.top_menu_ids`"}}
					{{foreach item=item from=$sponsors_groups_ids name="data"}}
						{{query_kvs select="single" table="`$config.tables_prefix`content_sources_groups" assign="source_group" where_content_source_group_id="`$item`"}}
						{{if $source_group.title!=''}}
							"{{$lang.urls.videos_by_sponsor_groups|replace:"%DIR%":$source_group.dir|replace:"%ID%":$source_group.source_group_id}}"{{if !$smarty.foreach.data.last}}, {{/if}}
						{{/if}}
					{{/foreach}}
				]

			}

		</script>
	{{/if}}

	{{if $storage.video_view_video_view.video_id>0}}
		<link rel="preload" as="script" href='{{$config.statics_url}}/js/player/video.js?v=8.4'>
		<link rel="preload" as="script" href="{{$config.statics_url}}/js/player/silvermine-videojs-quality-selector.min.js">
		<link rel="preload" as="script" href="{{$config.statics_url}}/js/player/videojs.thumbnails.js">
		<link rel="preload" as="script" href="{{$config.statics_url}}/vpaid/videojs_5.vast.vpaid.min.js">
		<link rel="preload" as="script" href="{{$config.statics_url}}/js/player/videojs.persistvolume.min.js">

		<meta property="og:type" content="video:other"/>
		<meta property="video:release_date" content="{{$storage.video_view_video_view.post_date|replace:" ":"T"}}Z"/>
		<meta property="video:duration" content="{{$storage.video_view_video_view.duration_minutes*60+$storage.video_view_video_view.duration_seconds}}"/>
		{{foreach from=$storage.video_view_video_view.categories item="category"}}
			<meta property="video:tag" content="{{$category.title}}"/>
		{{/foreach}}
		{{*{{foreach from=$storage.video_view_video_view.tags item="tag"}}
			<meta property="video:tag" content="{{$tag.tag}}"/>
		{{/foreach}}*}}

                {{assign var="duration_hours" value=$storage.video_view_video_view.duration_minutes/60|intval}}
                {{assign var="duration_minutes" value=$storage.video_view_video_view.duration_minutes-$duration_hours*60}}
                {{assign var="duration_seconds" value=$storage.video_view_video_view.duration_seconds}}

				{{if $storage.video_view_video_view.content_source_as_string!=''}}
			{{assign var="title1" value="`$storage.video_view_video_view.content_source_as_string` - "}}
		{{/if}}
		{{if count($storage.video_view_video_view.models)>0}}
			{{assign var="title2" value=""}}
			{{foreach item="item" from=$storage.video_view_video_view.models name="data2"}}
				{{if !$smarty.foreach.data.last}}
					{{assign var="title2" value="`$title2``$item.title`, "}}
				{{else}}
					{{assign var="title2" value="`$title2``$item.title`"}}
				{{/if}}
			{{/foreach}}
		{{/if}}
		{{if $storage.video_view_video_view.title!=''}}
			{{assign var="title" value="`$title1``$title2` - `$storage.video_view_video_view.title`"}}
		{{else}}
			{{assign var="title" value="`$title1``$title2`"}}
		{{/if}}

		<script type="application/ld+json">
			{
				"@context": "https://schema.org",
				"@type": "VideoObject",
				"name": "{{$title|json_encode|trim:'"'}}",
				"description": "{{$storage.video_view_video_view.description|default:$title|json_encode|trim:'"'}}",
				"thumbnailUrl": "{{$storage.video_view_video_view.preview_url}}",
				"uploadDate": "{{$storage.video_view_video_view.post_date|replace:" ":"T"}}Z",
				"duration": "PT{{$duration_hours}}H{{$duration_minutes}}M{{$duration_seconds}}S",
				{{assign var="postfix" value=$lang.videos.sitemap_format_standard}}
				{{if $storage.video_view_video_view.is_private==2}}
					{{assign var="postfix" value=$lang.videos.sitemap_format_premium}}
				{{/if}}
				{{if $storage.video_view_video_view.formats[$postfix].file_url!=''}}
					"contentUrl": "{{$storage.video_view_video_view.formats[$postfix].file_url}}",
				{{else}}
					"embedUrl": "{{$config.project_url}}/embed/{{$storage.video_view_video_view.video_id}}",
				{{/if}}
				"interactionStatistic": [
					{
						"@type": "InteractionCounter",
						"interactionType": "http://schema.org/WatchAction",
						"userInteractionCount": "{{$storage.video_view_video_view.video_viewed}}"
					},
					{
						"@type": "InteractionCounter",
						"interactionType": "http://schema.org/LikeAction",
						"userInteractionCount": "{{$storage.video_view_video_view.rating_amount}}"
					}
				]
			}
		</script>



		{{* <script src='https://vjs.zencdn.net/7.5.5/video.js'></script>
		<script src="https://unpkg.com/silvermine-videojs-quality-selector/dist/js/silvermine-videojs-quality-selector.min.js"></script>
		<script src="https://cdnjs.cloudflare.com/ajax/libs/videojs-thumbnails/0.1.1/videojs.thumbnails.js"></script>
		<script src="/vpaid/videojs_5.vast.vpaid.min.js?v={{$smarty.now}}"></script>
		<script src="{{$config.statics_url}}/js/videojs.persistvolume.js?v={{$smarty.now}}"></script> *}}


		{{include file="include_css_videojs.tpl"}}

	{{else}}
		<meta property="og:type" content="website"/>
	{{/if}}
	{{if $storage.video_view_video_view.video_id>0 && $lang.twitter_account}}
		{{if $config.device=='desktop'}}
			{{assign var="thumb_size" value=$lang.videos.thumb_size}}
		{{else}}
			{{assign var="thumb_size" value=$lang.videos.thumb_size2}}
		{{/if}}
		<meta name="twitter:card" content="player"/>
		<meta name="twitter:site" content="{{$lang.twitter_account}}"/>
		<meta name="twitter:title" content="{{$storage.video_view_video_view.title|mb_ucfirst}}"/>
		<meta name="twitter:description" content="{{$storage.video_view_video_view.description|mb_ucfirst}}"/>
		<meta name="twitter:image" content="https://img.{{$config.project_name}}/{{$storage.video_view_video_view.dir_path}}/{{$storage.video_view_video_view.video_id}}/{{$thumb_size}}/{{$storage.video_view_video_view.screen_main}}.jpg"/>
		<meta name="twitter:player" content="{{$config.project_url}}/embed/{{$storage.video_view_video_view.video_id}}"/>
		<meta name="twitter:player:width" content="480"/>
		<meta name="twitter:player:height" content="270"/>
	{{/if}}
	{{if $page_id=='index2'}}
		<script src="{{$config.statics_url}}/files/swiper-bundle.min.js?v=8.3"></script>
		<link rel="stylesheet" href="{{$config.statics_url}}/files/swiper-bundle.min.css">
	{{/if}}


	<link href="{{$config.statics_url}}/styles/jquery.fancybox-metal.css?v=8.3" rel="stylesheet" type="text/css"/>
	{{if $smarty.get.new_css=='true'}}
		<link href="{{$config.statics_url}}/styles/style_new.css?v=1.3" rel="stylesheet" type="text/css"/>
	{{else}}
		<link href="{{$config.statics_url}}/styles/main_style.css?v=1.5" rel="stylesheet" type="text/css"/>
	{{/if}}
	{{* {{include file="include_css.tpl"}} *}}
	<link href="{{$config.statics_url}}/styles/custom.css?v=1.6" rel="stylesheet" type="text/css"/>

	<script src="{{$config.statics_url}}/js/main.deps.1.js?v=8.3"></script>
<!--USER_COUNTRY_CODE_DO_NOT_REMOVE-->
</head>
<body class="{{$page_id}}_page{{if $page_id=='index2'}} new_page{{/if}}{{if $smarty.get.thumb==1}} new_page1{{/if}}">
{{insert name="getAdv" place_id="age_verification"}}
<div class="container">
	<div class="header">
		<div class="header__top">
			<div class="content header__top-container">
			    <div class="logo">
            				<a href="{{$lang.urls.home}}">
            					<img loading="lazy" class="js-logo main-logo-l" src="{{$lang.url.logo_active|replace:"%1%":"%theme%"}}" data-light="{{$lang.url.logo_white}}" data-dark="{{$lang.url.logo_black}}" width="221" height="61" alt="{{$lang.project_name}}">
            				</a>
            			</div>
            			{{include file="include_script_theme.tpl"}}
            			<script>
            				function getParameterByName(name) {
            					url = window.location.href;
            					name = name.replace(/[\[\]]/g, '\\$&');
            					var regex = new RegExp('[?&]' + name + '(=([^&#]*)|&|#|$)'),
            						results = regex.exec(url);
            					if (!results) return null;
            					if (!results[2]) return '';
            					return decodeURIComponent(results[2].replace(/\+/g, ' '));
            				}

            				function readCookieDelit(name) {
            					var name_cook = name + "=";
            					var spl = document.cookie.split(';');
            					for(var i=0; i<spl.length; i++) {
            						var c = spl[i];
            						while (c.charAt(0)==' ') c = c.substring(1, c.length);
            						if(c.indexOf(name_cook) == 0) return c.substring(name_cook.length, c.length);
            					}
            					return null;
            				}

            				var bodyElement = document.body;
            				var kt_rt_theme = readCookieDelit('kt_rt_theme');
            				var imgElement = document.querySelector('.js-logo.main-logo-l');
            				var shouldBreak = false;
            				for (var arrayName in arrayOfObjects) {
            					if (arrayOfObjects.hasOwnProperty(arrayName)) {
            						var array = arrayOfObjects[arrayName];
            						for (var key in array) {
            							if (array.hasOwnProperty(key)) {
            								var values = array[key];
            								for (var i = 0; i < values.length; i++) {
            									var value = values[i];
            									sid = getParameterByName(key);
            									if (sid==value) {
            										var chosen_topic = arrayName;
            										shouldBreak = true;
                                    				break;
            									}
            								}
            							}
            							if (shouldBreak) {
            								break;
            							}
            						}
            					}
            					if (shouldBreak) {
            						break;
            					}
            				}

            				if (chosen_topic!==undefined) {
            					var date = new Date(new Date().getTime() + 365 * 24 * 60 * 60 * 1000);
            					bodyElement.classList.remove("dark");
            					bodyElement.classList.add(chosen_topic);
            					document.cookie = "kt_rt_theme="+chosen_topic+"; path=/; expires=" + date.toUTCString();
            					var dataLightValue = imgElement.getAttribute('data-' + chosen_topic);
            				} else if (kt_rt_theme == 'dark') {
            					bodyElement.classList.add("dark");
            					bodyElement.classList.remove("light");
            					var dataLightValue = imgElement.getAttribute('data-dark');
            				} else if (kt_rt_theme == 'light') {
            					bodyElement.classList.add("light");
            					bodyElement.classList.remove("dark");
            					var dataLightValue = imgElement.getAttribute('data-light');
            				} else {
            					var date = new Date(new Date().getTime() + 365 * 24 * 60 * 60 * 1000);
            					bodyElement.classList.add(default_theme);
            					document.cookie = "kt_rt_theme="+default_theme+"; path=/; expires=" + date.toUTCString();
            					var dataLightValue = imgElement.getAttribute('data-' + default_theme);
            				}
            				imgElement.setAttribute('src', dataLightValue);
            			</script>
            			<div class="search">
            				<form id="search_form"action="{{$lang.urls.search}}" method="get" data-url="{{$lang.urls.search_query}}">
            					<button type="submit" class="search-button" aria-label="{{$lang.search_box.search_action}}">{{$lang.search_box.search_action}}</button>

            				    <input type="text" id="search" class="js-autocomplete" required name="q" placeholder="{{$lang.search_box.search_hint}}..." value="{{$storage.list_videos_videos_list_search_result.search_keyword}}" autocomplete="off"/>
                                <!--button class="search-clear" aria-label="search clear">
                                    <svg width="30" height="30" viewBox="0 0 20 20" fill="none"
                                        xmlns="http://www.w3.org/2000/svg">
                                        <path d="M15.8334 5.34175L14.6584 4.16675L10.0001 8.82508L5.34175 4.16675L4.16675 5.34175L8.82508 10.0001L4.16675 14.6584L5.34175 15.8334L10.0001 11.1751L14.6584 15.8334L15.8334 14.6584L11.1751 10.0001L15.8334 5.34175Z" fill="#777a81" fill-opacity="1"></path>
                                    </svg>
                                </button-->
            				</form>
            			</div>
            			<button class="header-burger" aria-label="burger">
            			    <span class="icon-open">
                                <svg width="26" height="26" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M2.5 15H17.5V13.3333H2.5V15ZM2.5 10.8333H17.5V9.16667H2.5V10.8333ZM2.5 5V6.66667H17.5V5H2.5Z" fill="#777a81" fill-opacity="1" />
                                </svg>
            				</span>
            				 <span class="icon-close">
                                <svg width="30" height="30" viewBox="0 0 20 20" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path d="M15.8334 5.34175L14.6584 4.16675L10.0001 8.82508L5.34175 4.16675L4.16675 5.34175L8.82508 10.0001L4.16675 14.6584L5.34175 15.8334L10.0001 11.1751L14.6584 15.8334L15.8334 14.6584L11.1751 10.0001L15.8334 5.34175Z" fill="#777a81" fill-opacity="1" />
                                </svg>
                            </span>
            			</button>
            			{{if $storage.list_videos_common_videos_list.sort_by=='post_date' && $storage.list_videos_common_videos_list.list_type==''}}
            				{{assign var="list_videos_type" value="latest"}}
            			{{elseif ($storage.list_videos_common_videos_list.sort_by=='rating' || $storage.list_videos_common_videos_list.sort_by=='rating_today' || $storage.list_videos_common_videos_list.sort_by=='rating_week' || $storage.list_videos_common_videos_list.sort_by=='rating_month') && $storage.list_videos_common_videos_list.list_type==''}}
            				{{assign var="list_videos_type" value="rating"}}
            			{{elseif ($storage.list_videos_common_videos_list.sort_by=='video_viewed' || $storage.list_videos_common_videos_list.sort_by=='video_viewed_today' || $storage.list_videos_common_videos_list.sort_by=='video_viewed_week' || $storage.list_videos_common_videos_list.sort_by=='video_viewed_month') && $storage.list_videos_common_videos_list.list_type==''}}
            				{{assign var="list_videos_type" value="video_viewed"}}
            			{{/if}}

            			<div class="lang-holder">
                            <a href="#" class="open-lang js-open-lang">
                                <img src="{{$config.statics_url}}/images/flags/svg/{{$config.locale|default:"us"|replace:"zh":"cn"|replace:"ja":"jp"|replace:"uk":"ua"|replace:"id":"ind"|replace:"cs":"cz"}}.svg{{if $config.locale=='id' || $config.locale=='ms' || $config.locale=='sv' || $config.locale=='vi'}}.png{{/if}}" alt="{{$config.locale|default:"us"|replace:"zh":"cn"|replace:"ja":"jp"}}" width="20" height="15">
                                <i class="icon-down"></i>
                            </a>

                            <div class="drop_lang">
                                {{foreach from=$lang.lang.code item="item"}}
                                    {{if ($item=='en' && $config.locale!='') || ($item!=$config.locale && $item!='en')}}
                                        {{if $item=='en'}}
                                            {{assign var="url_lang" value="`$config.project_url2`"}}
                                            {{assign var="url_request" value=$smarty.server.REQUEST_URI|substr:3}}
                                        {{else}}
                                            {{if $config.locale!=''}}
                                                {{assign var="url_lang" value="`$config.project_url2`/`$item`/"}}
                                                {{assign var="url_request" value=$smarty.server.REQUEST_URI|substr:4}}
                                            {{else}}
                                                {{assign var="url_lang" value="`$config.project_url2`/`$item`"}}
                                                {{assign var="url_request" value=$smarty.server.REQUEST_URI}}
                                            {{/if}}
                                        {{/if}}
                                        <a href="{{$url_lang}}{{$url_request}}">
                                            <img class="{{if $lang.enable_thumb_lazyload=='true' && $config.device!='mobile'}}lazyload{{/if}}" {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-src{{else}}src{{/if}}="{{$config.statics_url}}/images/flags/svg/{{$item|replace:"en":"us"|replace:"zh":"cn"|replace:"ja":"jp"|replace:"uk":"ua"|replace:"id":"ind"|replace:"cs":"cz"}}.svg{{if $item=='id' || $item=='ms' || $item=='sv' || $item=='vi'}}.png{{/if}}" alt="{{$item|replace:"en":"us"|replace:"zh":"cn"|replace:"ja":"jp"}}" width="20" height="15">
                                            <span class="text">{{$lang.lang.country[$item]}}</span>
                                        </a>
                                    {{/if}}
                                {{/foreach}}
                            </div>
                        </div>

            			<button class="header-search" aria-label="header search">
            				<span class="icon icon-open"></span>
            				<span class="icon-close hidden">
                                <svg width="30" height="30" viewBox="0 0 20 20" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path d="M15.8334 5.34175L14.6584 4.16675L10.0001 8.82508L5.34175 4.16675L4.16675 5.34175L8.82508 10.0001L4.16675 14.6584L5.34175 15.8334L10.0001 11.1751L14.6584 15.8334L15.8334 14.6584L11.1751 10.0001L15.8334 5.34175Z" fill="#777a81" fill-opacity="1" />
                                </svg>
                            </span>
            			</button>
			</div>


			<nav>
                <div class="navigation">
                    <div class="primary">
                        <button class="button header-close" aria-label="header close">
                            <span class="icon">
                                <svg width="30" height="30" viewBox="0 0 20 20" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path d="M15.8334 5.34175L14.6584 4.16675L10.0001 8.82508L5.34175 4.16675L4.16675 5.34175L8.82508 10.0001L4.16675 14.6584L5.34175 15.8334L10.0001 11.1751L14.6584 15.8334L15.8334 14.6584L11.1751 10.0001L15.8334 5.34175Z" fill="#777a81" fill-opacity="1" />
                                </svg>
                            </span>
                        </button>
                        {{* <div class="item-list">
                            <a class="link_img" href="https://theporndude.com/" target="_blank" rel="nofollow" onclick="ym(61864270,'reachGoal','open_porndude')">
                                <img loading="lazy" src="{{$config.statics_url}}/img/hardlinks/theporndude.png" alt="ThePornDude" width="20" height="20">
                                ThePornDude
                            </a>
                        </div> *}}
                        <div class="dropdown item-list nav-menu-item">
                            <a class="dropdown-link" href="javascript:void(0);">
                                {{$lang.header.primary_menu_videos}}
                                <svg class="svg-icon svg-icon-chevron" aria-hidden="true"><use xlink:href="#chevron"></use></svg>
                            </a>
                            <div class="dropdown-content">
                                <!--div class="dropdown-list"-->
                                    <a href="{{$lang.urls.videos_latest_updates}}" {{if $page_id=='videos_list_latest'}}class="selected"{{/if}} id="item2">{{$lang.header.primary_menu_latest}}</a>
                                    <a href="{{$lang.urls.videos_top_rated}}" id="item3" {{if $page_id=='videos_list' && $list_videos_type=='rating'}}class="selected"{{/if}}>{{$lang.header.primary_menu_top_rated}}</a>
                                    <a href="{{$lang.urls.videos_most_popular}}" id="item4" {{if $page_id=='videos_list' && $list_videos_type=='video_viewed'}}class="selected"{{/if}}>{{$lang.header.primary_menu_most_popular}}</a>
                                <!--/div-->
                            </div>
                        </div>
                        <ul>
                            <li class="nav-menu-item desktop-hidden {{if $page_id=='videos_list_latest'}} selected{{/if}}">
                                <a href="{{$lang.urls.videos_latest_updates}}">{{$lang.header.primary_menu_latest}}</a>
                            </li>
                            <li class="nav-menu-item desktop-hidden {{if $page_id=='videos_list' && $list_videos_type=='rating'}} selected{{/if}}">
                                <a href="{{$lang.urls.videos_top_rated}}">{{$lang.header.primary_menu_top_rated}}</a>
                            </li>
                            <li class="nav-menu-item desktop-hidden {{if $page_id=='videos_list' && $list_videos_type=='video_viewed'}} selected{{/if}}">
                                <a href="{{$lang.urls.videos_most_popular}}" >{{$lang.header.primary_menu_most_popular}}</a>
                            </li>
                            {{if $lang.enable_models=='true'}}
                                <li class="nav-menu-item {{if $page_id=='models_videos' || $page_id=='models_albums'}} selected{{/if}}">
                                    <a href="{{$lang.urls.models_videos}}" id="item8">{{$lang.header.primary_menu_models}}</a>
                                </li>
                            {{/if}}
                            {{if $lang.enable_sponsors=='true'}}
                                <li class="nav-menu-item {{if $page_id=='sponsors_videos' || $page_id=='sponsors_albums'}} selected{{/if}}">
                                    <a href="{{$lang.urls.sponsors_videos}}" id="item7">{{$lang.header.primary_menu_sponsors}}</a>
                                </li>
                            {{/if}}
                            {{if $lang.enable_categories=='true'}}
                                <li class="nav-menu-item{{if $page_id =='categories_videos' || $page_id=='categories_albums'}} selected{{/if}}">
                                    <a href="{{$lang.urls.categories_videos}}" id="item6">{{$lang.header.primary_menu_categories}}</a>
                                </li>
                            {{/if}}
                            {{*if $lang.enable_upload_videos=='true'}}
                                <li class="primary--upload">
                                    <a href="{{$lang.urls.memberzone_upload}}">{{$lang.header.primary_menu_upload}}</a>
                                </li>
                            {{/if*}}

                            <li class="nav-menu-item lang-holder">
                                <a href="#" class="open-lang js-open-lang">
                                    <img src="{{$config.statics_url}}/images/flags/svg/{{$config.locale|default:"us"|replace:"zh":"cn"|replace:"ja":"jp"|replace:"uk":"ua"|replace:"id":"ind"|replace:"cs":"cz"}}.svg{{if $config.locale=='id' || $config.locale=='ms' || $config.locale=='sv' || $config.locale=='vi'}}.png{{/if}}" alt="{{$config.locale|default:"us"|replace:"zh":"cn"|replace:"ja":"jp"}}" width="20" height="15">
                                    <span class="text">{{$config.locale|default:"En"|replace:"zh":"cn"|replace:"ja":"jp"}}</span>
                                    <i class="icon-down"></i>
                                </a>

                                <div class="drop_lang">
                                    {{foreach from=$lang.lang.code item="item"}}
                                        {{if ($item=='en' && $config.locale!='') || ($item!=$config.locale && $item!='en')}}
                                            {{if $item=='en'}}
                                                {{assign var="url_lang" value="`$config.project_url2`"}}
                                                {{assign var="url_request" value=$smarty.server.REQUEST_URI|substr:3}}
                                            {{else}}
                                                {{if $config.locale!=''}}
                                                    {{assign var="url_lang" value="`$config.project_url2`/`$item`/"}}
                                                    {{assign var="url_request" value=$smarty.server.REQUEST_URI|substr:4}}
                                                {{else}}
                                                    {{assign var="url_lang" value="`$config.project_url2`/`$item`"}}
                                                    {{assign var="url_request" value=$smarty.server.REQUEST_URI}}
                                                {{/if}}
                                            {{/if}}
                                            <a href="{{$url_lang}}{{$url_request}}">
                                                <img class="{{if $lang.enable_thumb_lazyload=='true' && $config.device!='mobile'}}lazyload{{/if}}" {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-src{{else}}src{{/if}}="{{$config.statics_url}}/images/flags/svg/{{$item|replace:"en":"us"|replace:"zh":"cn"|replace:"ja":"jp"|replace:"uk":"ua"|replace:"id":"ind"|replace:"cs":"cz"}}.svg{{if $item=='id' || $item=='ms' || $item=='sv' || $item=='vi'}}.png{{/if}}" alt="{{$item|replace:"en":"us"|replace:"zh":"cn"|replace:"ja":"jp"}}" width="20" height="15">
                                                <span class="text">{{$lang.lang.country[$item]}}</span>
                                            </a>
                                        {{/if}}
                                    {{/foreach}}
                                </div>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
		</div>
			<div class="header__sites">
				<div class="content">
					<div class="sites__list">
						{{* <a class="sites__item sites__item--hl" href="https://go.xlivrdr.com/smartpop/267017caee6bad0e0542417c3b8aa103ea934ed9a048a8ac62d86ce7470b91c4?userId=f52aaee959473920aab5a321063e754bf17c1fa5e9a38eb38e561cfe70103622" rel="noopener nofollow" target="_blank">Live Girls</a>
						<a class="sites__item sites__item--hl" href="https://www.deepswap.ai?utm_source=ph&cp_id=nav" rel="noopener nofollow" target="_blank">Make Deepfakes</a>
						<a class="sites__item sites__item--hl" href="https://onlyporn.tube/" target="_blank">
							<span style="font-size: 16px">&#128247;</span>
							OnlyFans
						</a> *}}
						{{if $lang.enable_sponsors=='true'}}
							{{assign var='sponsors_groups_ids' value=','|explode:"`$lang.sponsors_groups.top_menu_ids`"}}
							{{foreach item=item from=$sponsors_groups_ids}}
								{{query_kvs select="single" table="`$config.tables_prefix`content_sources_groups" assign="source_group" where_content_source_group_id="`$item`"}}
								{{if $source_group.title!=''}}
									<a class="sites__item" href="{{$lang.urls.videos_by_sponsor_groups|replace:"%DIR%":$source_group.dir|replace:"%ID%":$source_group.source_group_id}}">{{$source_group.title}}</a>
								{{/if}}
							{{/foreach}}
						{{/if}}
					</div>
					{{if $lang.enable_sponsors=='true'}}
                        <a href="{{$lang.urls.sponsors_videos}}" class="sites__item sites__all">
                            {{$lang.btn.view_all}}
                        </a>
                    {{/if}}
				</div>
			</div>
	</div>
