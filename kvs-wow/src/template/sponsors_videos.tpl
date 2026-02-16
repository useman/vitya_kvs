{{insert name="getBlock" block_id="list_content_sources" block_name="Sponsors List" assign="list_content_sources_result"}}

{{assign var="page_title" value=$lang.html.sponsors_videos_title2}}
{{assign var="page_description" value=$lang.html.sponsors_videos_description2}}

{{if $smarty.get.sort_by!=''}}
	{{assign var="page_title" value=$lang.html.sponsors_videos_title[$storage.list_content_sources_sponsors_list.sort_by]}}
	{{assign var="page_description" value=$lang.html.sponsors_videos_description[$storage.list_content_sources_sponsors_list.sort_by]}}
{{/if}}
{{if $smarty.get.type_sort!=''}}
	{{assign var="page_title" value=$lang.html.sponsors_videos_title3[$smarty.get.type_sort]}}
	{{assign var="page_description" value=$lang.html.sponsors_videos_description3[$smarty.get.type_sort]}}
{{/if}}
{{assign var="page_keywords" value=$lang.html.sponsors_videos_keywords[$storage.list_content_sources_sponsors_list.sort_by]}}
{{assign var="page_next" value=$storage.list_content_sources_sponsors_list.page_next}}
{{assign var="page_prev" value=$storage.list_content_sources_sponsors_list.page_prev}}
{{assign var="page_canonical" value=$lang.urls.sponsors_videos}}

{{if $storage.list_content_sources_sponsors_list.page_now>1}}
	{{if $page_title!=''}}
		{{assign var="page_title" value=$lang.html.default_paginated_title|replace:"%1%":$page_title|replace:"%2%":$storage.list_content_sources_sponsors_list.page_now}}
	{{/if}}
	{{if $page_description!=''}}
		{{assign var="page_description" value=$lang.html.default_paginated_description|replace:"%1%":$page_description|replace:"%2%":$storage.list_content_sources_sponsors_list.page_now}}
	{{/if}}
{{/if}} 

{{include file="include_header_general.tpl"}}

	<div class="content custom">
		<div class="main-content">
			{{if $lang.enable_sidebar=='true' && $config.device=='desktop'}}
				<div class="sidebar" id="sidebar">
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
				{{$list_content_sources_result|smarty:nodefaults}}
			</div>
		</div>
		<div class="page_desc">
			<h2>{{$lang.html.seo_title|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}</h2>
			{{$lang.html.seo_text|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}
		</div>
	</div>
	{{insert name="getGlobal" global_id="search_results_similar_searches"}}

{{include file="include_footer_general.tpl"}}