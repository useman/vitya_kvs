<div id="{{$block_uid}}">
	{{assign var="categories_string" value=""}}
	{{assign var="categories_ids" value=""}}

	{{if is_array($categories_info)}}
		{{foreach name="data" item="item" from=$categories_info}}
			{{assign var="categories_string" value="`$categories_string``$item.title`"}}
			{{assign var="categories_ids" value="`$categories_ids``$item.category_id`"}}
			{{if !$smarty.foreach.data.last}}
				{{assign var="categories_string" value="`$categories_string`, "}}
				{{assign var="categories_ids" value="`$categories_ids`,"}}
			{{/if}}
		{{/foreach}}
		{{if $categories_ids!='' && $lang.search_options_categories_all_in_one=='true'}}
			{{assign var="categories_ids" value="`$categories_ids`,all"}}
		{{/if}}
		{{if $lang.search_options_categories_grouped=='true'}}
			{{assign var="categories_ids" value="`$smarty.get.category_ids`"}}
		{{/if}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_categories[$sort_by]|default:$lang.videos.list_title_by_categories.post_date|replace:"%1%":$categories_string}}
	{{/if}}

	{{if $list_type=='search'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_search[$sort_by]|default:$lang.videos.list_title_by_search.relevance|replace:"%1%":$search_keyword}}
	{{/if}}

	{{if $list_videos_title==''}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_sorting[$sort_by]|default:$lang.videos.list_title_by_sorting.post_date}}
	{{/if}}

	{{assign var="query_text" value=$search_keyword|rawurlencode}}

	{{assign var="list_videos_show_sorting" value="true"}}
	{{assign var="list_videos_custom_sort_parameters" value="q:`$query_text`;category_ids:`$categories_ids`"}}
	{{assign var="list_videos_use_h1" value="true"}}
	{{include file="include_list_videos_block_common.tpl"}}

	{{assign var="pagination_variable" value="from_videos+from_albums"}}
	{{assign var="pagination_custom_parameters" value="q:`$query_text`;category_ids:`$categories_ids`"}}
	{{assign var="pagination_no_links" value="search"}}
	{{include file="include_pagination_block_common.tpl"}}
</div>