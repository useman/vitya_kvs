<div class="tags-related">
	<a class="tags__item{{if $smarty.get.cs_group!=''}} all_network{{/if}}" href="{{$lang.urls.videos_by_sponsor_groups|replace:"%DIR%":$group_info.dir|replace:"%ID%":$group_info.content_source_group_id}}" title="{{$lang.btn.videos_by_sponsor_groups}}">
		{{$lang.btn.videos_by_sponsor_groups}}
	</a> 
	{{foreach item="item" from=$data}}
		<a class="tags__item{{if $smarty.get.cs==$item.dir}} all_network{{/if}}" href="{{$lang.urls.videos_by_sponsor|replace:"%DIR%":$item.dir|replace:"%ID%":$item.content_source_id}}" title="{{$item.title}}">
			{{$item.title}}
		</a> 
	{{/foreach}}
</div>