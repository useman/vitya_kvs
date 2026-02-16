{{if count($data)>0}}
	{{foreach item="item" from=$data}}
		{{if count($item.categories)>0}}
			<div class="headline">
				<h2><a class="icon icon-categories" href="{{$lang.urls.categories_albums_by_group|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_group_id}}">{{$item.title}}</a></h2>
			</div>
			<ul class="list">
				{{foreach item="item_category" from=$item.categories}}
					{{if $item_category.total_albums>0}}
						<li>
							<a href="{{$lang.urls.albums_by_category|replace:"%DIR%":$item_category.dir|replace:"%ID%":$item_category.category_id}}">{{$item_category.title}}<span class="rating">{{$item_category.total_albums}}</span></a>
						</li>
					{{/if}}
				{{/foreach}}
			</ul>
		{{/if}}
	{{/foreach}}
{{/if}}