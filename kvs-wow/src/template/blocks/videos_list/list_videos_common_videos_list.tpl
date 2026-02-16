<div id="{{$block_uid}}">
	{{if $list_type=='categories' && $model!=''}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_model_category[$sort_by]|default:$lang.videos.list_title_by_model_category.post_date|replace:"%1%":$model|replace:"%2%":$category}}
	{{elseif $list_type=='tags'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_tag[$sort_by]|default:$lang.videos.list_title_by_tag.post_date|replace:"%1%":$tag}}
	{{elseif $list_type=='categories'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_category[$sort_by]|default:$lang.videos.list_title_by_category.post_date|replace:"%1%":$category}}
	{{elseif $list_type=='models'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_model[$sort_by]|default:$lang.videos.list_title_by_model.post_date|replace:"%1%":$model}}
	{{elseif $list_type=='content_sources'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_sponsor[$sort_by]|default:$lang.videos.list_title_by_sponsor.post_date|replace:"%1%":$content_source}}
	{{elseif $list_type=='content_sources_groups'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_sponsor_groups[$sort_by]|default:$lang.videos.list_title_by_sponsor_groups.post_date|replace:"%1%":$content_source_group}}
	{{elseif $list_type=='dvds'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_channel[$sort_by]|default:$lang.videos.list_title_by_channel.post_date|replace:"%1%":$dvd}}
	{{elseif $is_private=='1'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_private[$sort_by]|default:$lang.videos.list_title_private.post_date}}
	{{elseif $is_private=='2'}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_premium[$sort_by]|default:$lang.videos.list_title_premium.post_date}}
	{{else}}
		{{assign var="list_videos_title" value=$lang.videos.list_title_by_sorting[$sort_by]|default:$lang.videos.list_title_by_sorting.post_date}}
		{{assign var="list_videos_show_rating_sorting" value="true"}}
		{{assign var="list_videos_show_popular_sorting" value="true"}}
	{{/if}}

	{{assign var="list_videos_show_sorting" value="true"}}
	{{assign var="list_videos_use_h1" value="true"}}
	{{include file="include_list_videos_block_common.tpl"}}

	{{if $list_type=='tags' || $list_type=='categories' || $list_type=='models' || $list_type=='content_sources'}}
		{{assign var="pagination_no_links" value="videos"}}
	{{/if}}
	{{include file="include_pagination_block_common.tpl"}}
</div>