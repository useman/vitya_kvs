<div class="tags-related">
	{{foreach item="item" from=$data}}
		<a class="tags__item" href="{{$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}" title="{{$item.title}}">
			{{$item.title}}
		</a> 
	{{/foreach}}
</div>