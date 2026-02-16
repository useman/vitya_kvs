<div class="block-model">
	<div class="block-model__info">
		<h2 class="block-model__title">{{$lang.videos.list_title_by_sponsor_groups_all|replace:"%1%":$group}}</h2>
		<div class="item">
			<div class="wrap">
				{{assign var="videos_view" value="0"}}
				{{foreach item="item" from=$data}}
					{{assign var="videos_view" value="`$videos_view+$item.avg_videos_popularity*$item.total_videos`"}}
				{{/foreach}}
				<div class="views">{{$videos_view}}</div>
			</div>
		</div>
	</div> 
</div>