{{insert name="getBlock" block_id="custom_list_videos" block_name="Videos List Search Result" assign="videos_list_result"}}
 
{{if $storage.custom_list_videos_videos_list_search_result.list_type=='search'}} 
	{{assign var="search_keyword" value=$storage.custom_list_videos_videos_list_search_result.search_keyword|capitalize}}

	{{assign var="page_title" value=$lang.html.search_title|replace:"%1%":$search_keyword|replace:"%1 %":$search_keyword|replace_tokens:$storage.custom_list_videos_videos_list_search_result}}
	{{assign var="page_description" value=$lang.html.search_description|replace:"%1%":$search_keyword|replace:"%1 %":$search_keyword|replace_tokens:$storage.custom_list_videos_videos_list_search_result}}
	{{assign var="page_keywords" value=$lang.html.search_keywords|replace:"%query%":$search_keyword|replace_tokens:$storage.custom_list_videos_videos_list_search_result}}
	{{if $storage.custom_list_videos_videos_list_search_result.sort_by=='post_date' || $storage.custom_list_videos_videos_list_search_result.sort_by=='video_viewed' || $storage.custom_list_videos_videos_list_search_result.sort_by=='rating'}}
		{{assign var="page_title" value=$lang.html.search_title_sort[$storage.custom_list_videos_videos_list_search_result.sort_by]|replace:"%1%":$search_keyword|replace:"%1 %":$search_keyword|replace_tokens:$storage.custom_list_videos_videos_list_search_result}}
		{{assign var="page_description" value=$lang.html.search_description_sort[$storage.custom_list_videos_videos_list_search_result.sort_by]|replace:"%1%":$search_keyword|replace:"%1 %":$search_keyword|replace_tokens:$storage.custom_list_videos_videos_list_search_result}}
	{{/if}}

	{{assign var="query" value=$storage.custom_list_videos_videos_list_search_result.search_keyword|replace:" ":"-"|replace:"&":"%26"|replace:"?":"%3F"|replace:"/":"%2F"}}
	{{assign var="page_canonical" value=$lang.urls.search_query|replace:"%QUERY%":$query}}
{{else}}
	{{assign var="page_title" value=$lang.html.advanced_search_title}}
	{{assign var="page_description" value=$lang.html.advanced_search_description}}
	{{assign var="page_keywords" value=$lang.html.advanced_search_keywords}}

	{{assign var="page_canonical" value=$lang.urls.search}}
{{/if}}

{{if $storage.custom_list_videos_videos_list_search_result.page_now>1}}
	{{if $page_title!=''}}
		{{assign var="page_title" value=$lang.html.default_paginated_title|replace:"%1%":$page_title|replace:"%2%":$storage.custom_list_videos_videos_list_search_result.page_now}}
	{{/if}}
	{{if $page_description!=''}}
		{{assign var="page_description" value=$lang.html.default_paginated_description|replace:"%1%":$page_description|replace:"%2%":$storage.custom_list_videos_videos_list_search_result.page_now}}
	{{/if}}
{{/if}}

{{include file="include_header_general.tpl"}}

	<div class="content custom">
		<div class="main-content">
			<div class="main-container">
				{{$videos_list_result|smarty:nodefaults}}
			</div>
		</div>
		<div class="page_desc">
			<h2>{{$lang.html.seo_title|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}</h2>
			{{$lang.html.seo_text|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}
		</div>
	</div>
	{{insert name="getGlobal" global_id="search_results_similar_searches"}}

{{include file="include_footer_general.tpl"}}