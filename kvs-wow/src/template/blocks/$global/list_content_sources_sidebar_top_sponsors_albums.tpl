<div class="headline">
	<h2><a class="icon icon-world" href="{{$lang.urls.sponsors_albums}}">{{$lang.sponsors.list_title_top_sponsors_sidebar}}</a></h2>
</div>
{{if count($data)>0}}
	<ul class="list">
		{{foreach item="item" from=$data}}
			<li>
				<a href="{{$lang.urls.albums_by_sponsor|replace:"%DIR%":$item.dir|replace:"%ID%":$item.content_source_id}}">{{$item.title}}<span class="rating">{{$item.total_albums}}</span></a>
			</li>
		{{/foreach}}
	</ul>
{{/if}}