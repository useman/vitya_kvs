<div class="block-model" data-id="{{$data.content_source_id}}">
	<div class="block-model__info">
		<h2 class="block-model__title">{{$lang.sponsors.info_title|replace:"%1%":$data.title}}</h2>
		<div class="item">
		<div class="wrap">
			{{assign var="views" value="`$data.avg_videos_popularity*$data.total_videos`"}}
			<div class="views">{{$views|replace:",":"."}}</div>
		</div>
		</div>
	</div> 
</div>