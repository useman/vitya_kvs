{{insert name="getBlock" block_id="custom_list_categories" block_name="Categories List" assign="categories_list_result"}}
{{insert name="getBlock" block_id="custom_list_categories" block_name="Categories List Thumbs" assign="categories_list_result_thumbs"}}

{{if $storage.custom_list_categories_categories_list.list_type=='groups'}}
	{{assign var="page_title" value=$storage.custom_list_categories_categories_list.group_info.title}}
	{{assign var="page_description" value=$storage.custom_list_categories_categories_list.group_info.description}}
	{{assign var="page_keywords" value=$lang.html.categories_videos_keywords}}
	{{assign var="page_canonical" value=$lang.urls.categories_videos_by_group|replace:"%DIR%":$storage.custom_list_categories_categories_list.group_info.dir|replace:"%ID%":$storage.custom_list_categories_categories_list.group_info.category_group_id}}
{{else}}
	{{assign var="page_title" value=$lang.html.categories_videos_title}}
	{{assign var="page_description" value=$lang.html.categories_videos_description}}
	{{assign var="page_keywords" value=$lang.html.categories_videos_keywords}}
	{{assign var="page_canonical" value=$lang.urls.categories_videos}}
{{/if}}
{{assign var="page_next" value=$storage.custom_list_categories_categories_list.page_next}}
{{assign var="page_prev" value=$storage.custom_list_categories_categories_list.page_prev}}

{{if $storage.custom_list_categories_categories_list.page_now>1}}
	{{if $page_title!=''}}
		{{assign var="page_title" value=$lang.html.default_paginated_title|replace:"%1%":$page_title|replace:"%2%":$storage.custom_list_categories_categories_list.page_now}}
	{{/if}}
	{{if $page_description!=''}}
		{{assign var="page_description" value=$lang.html.default_paginated_description|replace:"%1%":$page_description|replace:"%2%":$storage.custom_list_categories_categories_list.page_now}}
	{{/if}}
{{/if}}

{{include file="include_header_general.tpl"}}

	<div class="content custom">
		<div class="main-content">
			<div class="main-container">
				{{$categories_list_result_thumbs|smarty:nodefaults}}
				{{$categories_list_result|smarty:nodefaults}}
			</div>
		</div>
	</div>

	{{*insert name="getGlobal" global_id="search_results_similar_searches"*}}

{{include file="include_footer_general.tpl"}}
