{{if count($data)>0}}
	<div class="headline">
		<h3><a href="{{$lang.urls.categories_videos}}">{{$lang.categories.list_title_top_categories_sidebar}}</a></h3>
	</div>
	<ul class="list">
		{{foreach item="item" from=$data}}
			{{if $item.category_group_id>0}}
				<li>
					<a href="{{$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}">
						{{if $item.category_group_id==$lang.shemale.category_group_id}}
							<svg class="icon icon-shemale"><use xlink:href="#icon-shemale"></use></svg>
						{{/if}}
						{{$item.title}}
					</a>
				</li>
			{{/if}}
		{{/foreach}}
	</ul>
{{/if}}