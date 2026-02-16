{{insert name="getBlock" block_id="list_videos" block_name="Latest Videos List" assign="latest_videos_list_result"}}

{{assign var="page_title" value=$lang.html.latest_videos_title}}
{{assign var="page_description" value=$lang.html.latest_videos_description}}
{{assign var="page_keywords" value=$lang.html.latest_videos_keywords}}
{{assign var="page_rss" value=$lang.urls.rss_videos}}
{{assign var="page_next" value=$storage.list_videos_latest_videos_list.page_next}}
{{assign var="page_prev" value=$storage.list_videos_latest_videos_list.page_prev}}
{{assign var="page_canonical" value=$lang.urls.videos_latest_updates}}

{{if $storage.list_videos_latest_videos_list.post_date_from==3}}
	{{assign var="page_title" value=$lang.html.latest_videos_title_3}}
	{{assign var="page_description" value=$lang.html.latest_videos_description_3}}
{{elseif $storage.list_videos_latest_videos_list.post_date_from==7}}
	{{assign var="page_title" value=$lang.html.latest_videos_title_7}}
	{{assign var="page_description" value=$lang.html.latest_videos_description_7}}
{{elseif $storage.list_videos_latest_videos_list.post_date_from==30}}
	{{assign var="page_title" value=$lang.html.latest_videos_title_30}}
	{{assign var="page_description" value=$lang.html.latest_videos_description_30}}
{{elseif $storage.list_videos_latest_videos_list.post_date_from==90}}
	{{assign var="page_title" value=$lang.html.latest_videos_title_90}}
	{{assign var="page_description" value=$lang.html.latest_videos_description_90}}
{{elseif $storage.list_videos_latest_videos_list.post_date_from==180}}
	{{assign var="page_title" value=$lang.html.latest_videos_title_180}}
	{{assign var="page_description" value=$lang.html.latest_videos_description_180}}
{{/if}}

{{if $storage.list_videos_latest_videos_list.page_now>1}}
	{{if $page_title!=''}}
		{{assign var="page_title" value=$lang.html.default_paginated_title|replace:"%1%":$page_title|replace:"%2%":$storage.list_videos_latest_videos_list.page_now}}
	{{/if}}
	{{if $page_description!=''}}
		{{assign var="page_description" value=$lang.html.default_paginated_description|replace:"%1%":$page_description|replace:"%2%":$storage.list_videos_latest_videos_list.page_now}}
	{{/if}}
{{/if}}

{{include file="include_header_general.tpl"}}

	<div class="content custom">
		<div class="main-content">
			{{if $lang.enable_sidebar=='true1'}}
				<div class="sidebar" id="sidebar">
					{{insert name="getAdv" place_id="right_sidebar"}}
					{{if $lang.enable_categories=='true' && $lang.enable_sidebar_categories=='true'}}
						{{insert name="getGlobal" global_id="list_categories_sidebar_top_categories_videos"}}
					{{/if}}
					{{if $lang.enable_models=='true' && $lang.enable_sidebar_models=='true'}}
						{{insert name="getGlobal" global_id="list_models_sidebar_top_models_videos"}}
					{{/if}}
					{{if $lang.enable_sponsors=='true' && $lang.enable_sidebar_sponsors=='true'}}
						{{insert name="getGlobal" global_id="list_content_sources_sidebar_top_sponsors_videos"}}
					{{/if}}
				</div>
			{{/if}}
			<div class="main-container">
				{{$latest_videos_list_result|smarty:nodefaults}}
			</div>
		</div>
		<div class="page_desc">
			<h2>{{$lang.html.seo_title|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}</h2>
			{{$lang.html.seo_text|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}
		</div>
	</div>
	{{insert name="getGlobal" global_id="search_results_similar_searches"}}

{{include file="include_footer_general.tpl"}}
