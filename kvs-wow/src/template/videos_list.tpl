{{if $smarty.get.cs!='' || $smarty.get.cs_group!=''}} 
	{{insert name="getBlock" block_id="list_content_sources" block_name="Content Sources Group" assign="list_similar_searches"}}
{{elseif $smarty.get.category!='' || $smarty.get.model!=''}} 
	{{insert name="getBlock" block_id="custom_list_categories" block_name="Categories" assign="list_similar_searches"}}
{{/if}}  
{{insert name="getBlock" block_id="list_videos" block_name="Common Videos List" assign="common_videos_list_result" var_list_similar_searches=$list_similar_searches|smarty:nodefaults}}
{{insert name="getBlock" block_id="list_videos" block_name="Preload Videos" assign="preload_list_result"}}

{{if $storage.list_videos_common_videos_list.list_type=='tags'}}
	{{assign var="page_title" value=$lang.html.videos_by_tag_title|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.tag_info}}
	{{assign var="page_description" value=$lang.html.videos_by_tag_description|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.tag_info}}
	{{assign var="page_keywords" value=$lang.html.videos_by_tag_keywords|replace_tokens:$storage.list_videos_common_videos_list.tag_info}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_by_tag|replace:"%DIR%":$storage.list_videos_common_videos_list.tag_info.tag_dir|replace:"%ID%":$storage.list_videos_common_videos_list.tag_info.tag_id}}
	{{assign var="page_canonical" value=$lang.urls.videos_by_tag|replace:"%DIR%":$storage.list_videos_common_videos_list.tag_info.tag_dir|replace:"%ID%":$storage.list_videos_common_videos_list.tag_info.tag_id}}

{{elseif $storage.list_videos_common_videos_list.list_type=='categories' && $storage.list_videos_common_videos_list.model==''}}
	{{assign var="title" value=$storage.list_videos_common_videos_list.category|capitalize}}
	{{assign var="page_title" value=$lang.html.videos_by_category_title[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.category_info|replace:"%1%":$title}}
	{{assign var="page_description" value=$lang.html.videos_by_category_description[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.category_info|replace:"%1%":$title}}
	{{assign var="page_keywords" value=$lang.html.videos_by_category_keywords|replace_tokens:$storage.list_videos_common_videos_list.category_info}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_by_category|replace:"%DIR%":$storage.list_videos_common_videos_list.category_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.category_info.category_id}}
	{{assign var="page_canonical" value=$lang.urls.videos_by_category|replace:"%DIR%":$storage.list_videos_common_videos_list.category_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.category_info.category_id}}
	{{if $storage.list_videos_common_videos_list.category_info.custom1!=''}}
		{{assign var="page_title" value=$storage.list_videos_common_videos_list.category_info.custom1}}
	{{/if}}
	{{if $storage.list_videos_common_videos_list.category_info.custom2!=''}}
		{{assign var="page_description" value=$storage.list_videos_common_videos_list.category_info.custom2}}
	{{/if}}

{{elseif $storage.list_videos_common_videos_list.list_type=='models' || $storage.list_videos_common_videos_list.model!=''}}
	{{assign var="title" value=$storage.list_videos_common_videos_list.model|capitalize}}
	{{assign var="page_title" value=$lang.html.videos_by_model_title[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.model_info|replace:"%1%":$title}}
	{{assign var="page_description" value=$lang.html.videos_by_model_description[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.model_info|replace:"%1%":$title}}
	{{assign var="page_keywords" value=$lang.html.videos_by_model_keywords|replace_tokens:$storage.list_videos_common_videos_list.model_info}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_by_model|replace:"%DIR%":$storage.list_videos_common_videos_list.model_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.model_info.model_id}}
	{{assign var="page_canonical" value=$lang.urls.videos_by_model|replace:"%DIR%":$storage.list_videos_common_videos_list.model_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.model_info.model_id}}

	{{if $storage.list_videos_common_videos_list.category!=''}}
		{{assign var="title2" value=$storage.list_videos_common_videos_list.category|capitalize}}
		{{assign var="page_title" value=$lang.html.videos_by_model_category_title[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.model_info|replace:"%title2%":$storage.list_videos_common_videos_list.category_info.title|replace:"%1%":$title|replace:"%2%":$title2}}
		{{assign var="page_description" value=$lang.html.videos_by_model_category_description[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.model_info|replace:"%description2%":$storage.list_videos_common_videos_list.category_info.description|replace:"%1%":$title|replace:"%2%":$title2}}
		{{assign var="page_keywords" value=$lang.html.videos_by_model_category_keywords|replace_tokens:$storage.list_videos_common_videos_list.model_info}}
		{{assign var="page_canonical" value=$lang.urls.videos_by_model_category|replace:"%DIR%":$storage.list_videos_common_videos_list.model_info.dir|replace:"%DIR2%":$storage.list_videos_common_videos_list.category_info.dir}}
	{{/if}}

{{elseif $storage.list_videos_common_videos_list.list_type=='content_sources'}}
	{{assign var="title" value=$storage.list_videos_common_videos_list.content_source|capitalize}}
	{{assign var="page_title" value=$lang.html.videos_by_sponsor_title[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.content_source_info|replace:"%1%":$title}}
	{{assign var="page_description" value=$lang.html.videos_by_sponsor_description[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.content_source_info|replace:"%1%":$title}}
	{{assign var="page_keywords" value=$lang.html.videos_by_sponsor_keywords|replace_tokens:$storage.list_videos_common_videos_list.content_source_info}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_by_sponsor|replace:"%DIR%":$storage.list_videos_common_videos_list.content_source_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.content_source_info.content_source_id}}
	{{assign var="page_canonical" value=$lang.urls.videos_by_sponsor|replace:"%DIR%":$storage.list_videos_common_videos_list.content_source_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.content_source_info.content_source_id}}

{{elseif $storage.list_videos_common_videos_list.list_type=='content_sources_groups'}}
	{{assign var="title" value=$storage.list_videos_common_videos_list.content_source_group|capitalize}}
	{{assign var="page_title" value=$lang.html.videos_by_sponsor_groups_title[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.content_source_group_info|replace:"%1%":$title}}
	{{assign var="page_description" value=$lang.html.videos_by_sponsor_groups_description[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"|replace_tokens:$storage.list_videos_common_videos_list.content_source_group_info|replace:"%1%":$title}}
	{{assign var="page_keywords" value=$lang.html.videos_by_sponsor_groups_keywords|replace_tokens:$storage.list_videos_common_videos_list.content_source_group_info}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_by_sponsor|replace:"%DIR%":$storage.list_videos_common_videos_list.content_source_group_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.content_source_group_info.content_source_id}}
	{{assign var="page_canonical" value=$lang.urls.videos_by_sponsor|replace:"%DIR%":$storage.list_videos_common_videos_list.content_source_group_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.content_source_group_info.content_source_id}}

{{elseif $storage.list_videos_common_videos_list.list_type=='dvds'}}
	{{assign var="page_title" value=$lang.html.videos_by_channel_title|replace_tokens:$storage.list_videos_common_videos_list.dvd_info}}
	{{assign var="page_description" value=$lang.html.videos_by_channel_description|replace_tokens:$storage.list_videos_common_videos_list.dvd_info}}
	{{assign var="page_keywords" value=$lang.html.videos_by_channel_keywords|replace_tokens:$storage.list_videos_common_videos_list.dvd_info}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_by_channel|replace:"%DIR%":$storage.list_videos_common_videos_list.dvd_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.dvd_info.dvd_id}}
	{{assign var="page_canonical" value=$lang.urls.videos_by_channel|replace:"%DIR%":$storage.list_videos_common_videos_list.dvd_info.dir|replace:"%ID%":$storage.list_videos_common_videos_list.dvd_info.dvd_id}}

{{elseif $storage.list_videos_common_videos_list.sort_by=='rating' || $storage.list_videos_common_videos_list.sort_by=='rating_today' || $storage.list_videos_common_videos_list.sort_by=='rating_week' || $storage.list_videos_common_videos_list.sort_by=='rating_month'}}
    {{assign var="page_title" value=$lang.html.top_rated_videos_title[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"}}
	{{assign var="page_description" value=$lang.html.top_rated_videos_description[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"}}
	{{assign var="page_keywords" value=$lang.html.top_rated_videos_keywords}}
	{{assign var="page_rss" value=$lang.urls.rss_videos}}
	{{assign var="page_next" value=$storage.list_videos_common_videos_list.page_next}}
	{{assign var="page_prev" value=$storage.list_videos_common_videos_list.page_prev}}
	{{assign var="page_canonical" value=$lang.urls.videos_top_rated}}

{{elseif $storage.list_videos_common_videos_list.sort_by=='video_viewed' || $storage.list_videos_common_videos_list.sort_by=='video_viewed_today' || $storage.list_videos_common_videos_list.sort_by=='video_viewed_week' || $storage.list_videos_common_videos_list.sort_by=='video_viewed_month'}}
    {{assign var="page_title" value=$lang.html.most_popular_videos_title[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"}}
	{{assign var="page_description" value=$lang.html.most_popular_videos_description[$storage.list_videos_common_videos_list.sort_by]|replace:"%1 %":"%1%"}}
	{{assign var="page_keywords" value=$lang.html.most_popular_videos_keywords}}
	{{assign var="page_rss" value=$lang.urls.rss_videos}}
	{{assign var="page_next" value=$storage.list_videos_common_videos_list.page_next}}
	{{assign var="page_prev" value=$storage.list_videos_common_videos_list.page_prev}}
	{{assign var="page_canonical" value=$lang.urls.videos_most_popular}}

{{elseif $storage.list_videos_common_videos_list.is_private=='1'}}
	{{assign var="page_title" value=$lang.html.private_videos_title}}
	{{assign var="page_description" value=$lang.html.private_videos_description}}
	{{assign var="page_keywords" value=$lang.html.private_videos_keywords}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_private}}
	{{assign var="page_next" value=$storage.list_videos_common_videos_list.page_next}}
	{{assign var="page_prev" value=$storage.list_videos_common_videos_list.page_prev}}
	{{assign var="page_canonical" value=$lang.urls.videos_private}}

{{elseif $storage.list_videos_common_videos_list.is_private=='2'}}
	{{assign var="page_title" value=$lang.html.premium_videos_title}}
	{{assign var="page_description" value=$lang.html.premium_videos_description}}
	{{assign var="page_keywords" value=$lang.html.premium_videos_keywords}}
	{{assign var="page_rss" value=$lang.urls.rss_videos_premium}}
	{{assign var="page_next" value=$storage.list_videos_common_videos_list.page_next}}
	{{assign var="page_prev" value=$storage.list_videos_common_videos_list.page_prev}}
	{{assign var="page_canonical" value=$lang.urls.videos_premium}}

{{else}}
	{{assign var="page_title" value=$lang.html.latest_videos_title}}
	{{assign var="page_description" value=$lang.html.latest_videos_description}}
	{{assign var="page_keywords" value=$lang.html.latest_videos_keywords}}
	{{assign var="page_rss" value=$lang.urls.rss_videos}}
	{{assign var="page_next" value=$storage.list_videos_common_videos_list.page_next}}
	{{assign var="page_prev" value=$storage.list_videos_common_videos_list.page_prev}}
	{{assign var="page_canonical" value=$lang.urls.videos_latest_updates}}

{{/if}}

{{if $storage.list_videos_common_videos_list.page_now>1}}
	{{if $page_title!=''}}
		{{assign var="page_title" value=$lang.html.default_paginated_title|replace:"%1%":$page_title|replace:"%2%":$storage.list_videos_common_videos_list.page_now}}
	{{/if}}
	{{if $page_description!=''}}
		{{assign var="page_description" value=$lang.html.default_paginated_description|replace:"%1%":$page_description|replace:"%2%":$storage.list_videos_common_videos_list.page_now}}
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
			{{if ($storage.list_videos_common_videos_list.list_type=='categories' || $storage.list_videos_common_videos_list.list_type=='multi_categories') && $storage.list_videos_common_videos_list.model==''}}
				{{insert name="getBlock" block_id="list_categories" block_name="Sidebar Categories Filter"}}
			{{/if}}
			<div class="main-container">
				{{if $storage.list_videos_common_videos_list.list_type=='content_sources_groups'}}
					{{insert name="getBlock" block_id="list_content_sources" block_name="Content Sources Group Info"}}
				{{elseif $storage.list_videos_common_videos_list.list_type=='content_sources'}}
					{{insert name="getBlock" block_id="content_source_view" block_name="Sponsor Info"}}
				{{elseif $storage.list_videos_common_videos_list.list_type=='models' || $storage.list_videos_common_videos_list.model!=''}}
					{{insert name="getBlock" block_id="model_view" block_name="Model Info"}}
				{{/if}}
				{{$common_videos_list_result|smarty:nodefaults}}
			</div>
		</div>
		<div class="page_desc">
			<h2>{{$lang.html.seo_title|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}</h2>
			{{$lang.html.seo_text|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}
		</div>
	</div>
	{{insert name="getGlobal" global_id="search_results_similar_searches"}}

{{include file="include_footer_general.tpl"}}