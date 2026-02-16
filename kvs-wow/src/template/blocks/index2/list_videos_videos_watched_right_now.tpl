<div id="{{$block_uid}}" class="hidden_thumbs">
    {{assign var="list_videos_title" value=$lang.videos.list_title_watched_right_now}}
    {{assign var="list_videos_use_h1" value="true"}}
	{{assign var="list_videos_show_more_link" value=$lang.urls.videos_top_rated_period.rating_today}}
    {{include file="include_list_videos_block_common.tpl"}}

	{{include file="include_pagination_block_common.tpl"}}
</div>