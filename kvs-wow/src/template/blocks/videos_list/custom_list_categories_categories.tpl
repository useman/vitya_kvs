<div class="tags-related">
	{{if $list_type=='model'}}
		<a class="tags__item{{if !$smarty.get.category}} all_network{{/if}}" href="{{$lang.urls.videos_by_model|replace:"%DIR%":$model.dir}}" title="{{$lang.videos.list_sorting_all_videos}}">
			{{$lang.videos.list_sorting_all_videos}}
		</a> 
	{{/if}}

	{{foreach item="item" from=$data}}
		{{if ($item.dir!=$smarty.get.category && $list_type!='model') || $list_type=='model'}}
			{{if $list_type=='model'}}
				{{assign var="url" value=$lang.urls.videos_by_model_category|replace:"%DIR%":$model.dir|replace:"%DIR2%":$item.dir}}
			{{else}}
				{{assign var="url" value=$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}
			{{/if}}
			<a class="tags__item{{if $smarty.get.category==$item.dir}} all_network{{/if}}" href="{{$url}}" title="{{$item.title}}">
				{{$item.title}}
			</a> 
		{{/if}}
	{{/foreach}}
</div>