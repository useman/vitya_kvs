<div class="headline">
	<h2><a class="icon icon-categories" href="{{$lang.urls.categories_albums}}">{{$lang.categories.list_title_top_categories_sidebar}}</a></h2>
</div>
{{if count($data)>0}}
	<ul class="list">
		{{foreach item="item" from=$data}}
			<li>
				<a href="{{$lang.urls.albums_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}">{{$item.title}}<span class="rating">{{$item.total_albums}}</span></a>
			</li>
		{{/foreach}}
	</ul>
{{/if}}