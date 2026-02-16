{{if count($data)>0}}
	<div class="sidebar__item">
		<div class="headline">
			<h3><a href="{{$lang.urls.sponsors_videos}}">{{$lang.sponsors.list_title_top_sponsors_sidebar}}</a></h3>
		</div>
		<ul class="list">
			{{foreach item="item" from=$data}}
				<li>
					<a href="{{$lang.urls.videos_by_sponsor|replace:"%DIR%":$item.dir|replace:"%ID%":$item.content_source_id}}">{{$item.title}}</a>
				</li>
			{{/foreach}}
		</ul>
	</div>
{{/if}}