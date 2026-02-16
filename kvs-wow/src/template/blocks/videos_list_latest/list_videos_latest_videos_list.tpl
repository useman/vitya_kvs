<div id="{{$block_uid}}">
	{{assign var="list_videos_title" value=$lang.videos.list_title_by_sorting.post_date}}
	{{assign var="list_videos_use_h1" value="true"}}
	{{assign var="list_videos_show_period" value="true"}}
	
	{{include file="include_list_videos_block_common.tpl"}}
	{{include file="include_pagination_block_common.tpl"}}
</div>