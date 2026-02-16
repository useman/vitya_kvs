<div class="box tags-cloud">
	{{foreach item="item" from=$data}}
		<a href="{{$lang.urls.videos_by_tag|replace:"%DIR%":$item.tag_dir|replace:"%ID%":$item.tag_id}}" style="{{if $item.is_bold==1}}font-weight: bold; {{/if}}font-size: {{$item.size}}px;">{{$item.tag|strtolower}}</a>
		&nbsp;&nbsp;
	{{/foreach}}
	<a href="{{$lang.urls.tags_videos}}" class="all">{{$lang.tags.label_all_tags}}</a>
</div>