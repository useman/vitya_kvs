{{if count($data)>0}}
	<div class="sidebar__item">
		<div class="headline">
			<h3><a href="{{$lang.urls.models_videos}}">{{$lang.models.list_title_top_models_sidebar}}</a></h3>
		</div>
		<ul class="list">
			{{foreach item="item" from=$data}}
				<li>
					<a href="{{$lang.urls.videos_by_model|replace:"%DIR%":$item.dir|replace:"%ID%":$item.model_id}}">{{$item.title}}</a>
				</li>
			{{/foreach}}
		</ul>
	</div>
{{/if}}