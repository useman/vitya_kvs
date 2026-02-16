<div class="headline">
	<h2><a class="icon icon-model" href="{{$lang.urls.models_albums}}">{{$lang.models.list_title_top_models_sidebar}}</a></h2>
</div>
{{if count($data)>0}}
	<ul class="list">
		{{foreach item="item" from=$data}}
			<li>
				<a href="{{$lang.urls.albums_by_model|replace:"%DIR%":$item.dir|replace:"%ID%":$item.model_id}}">{{$item.title}}<span class="rating">{{$item.total_albums}}</span></a>
			</li>
		{{/foreach}}
	</ul>
{{/if}}