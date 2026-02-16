<div id="{{$block_uid}}">
	{{assign var="list_videos_title" value=$lang.videos.list_title_by_sorting[$sort_by]|default:$lang.videos.list_title_by_sorting.post_date}}
	{{assign var="list_videos_show_more_link" value=$lang.urls.videos_latest_updates}}
	{{include file="include_list_videos_block_common.tpl"}}

	{{assign var="pagination_url_prefix" value=$lang.urls.videos_latest_updates|trim:"/"}}
	{{include file="include_pagination_block_common.tpl"}}
</div>