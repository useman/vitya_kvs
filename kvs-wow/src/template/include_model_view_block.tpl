<div class="block-model" data-id="1194">
	<div class="img">
		{{if $data[$lang.models.website_field]!=''}}
			<a href="{{$data[$lang.models.website_field]}}" target="_blank">
		{{/if}}
		{{if $data.screenshot1!=''}}
			<img loading="lazy" class="thumb" src="{{$data.base_files_url}}/{{$data.screenshot1}}" alt="{{$data.title}}">
		{{else}}
			<span loading="lazy" class="no-thumb">{{$lang.models.info_no_image}}</span>
		{{/if}}
		{{if $data[$lang.models.website_field]!=''}}
			</a>
		{{/if}}
	</div>
	<div class="block-model__info">
		<div class="block-model__headline">
			<h2 class="block-model__title">{{$lang.models.info_title|replace:"%1%":$data.title}}</h2>

			{{if $data.country_id!='' && $data.country_id!='0'}}
			<a href="{{$lang.urls.models_videos}}?country_id={{$data.country_id}}" title="{{$list_countries[$data.country_id]}}" class="country">
				<img loading="lazy" {{if $lang.enable_thumb_lazyload=='true'}}class="lazy-load"{{/if}} {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-original{{else}}src{{/if}}="{{$lang.urls.list_countries_code_src}}{{$lang.list_countries_code[$data.country_id]}}.svg">
			</a>
			{{/if}}
		</div>
		<div class="wrap block-model__statistics">
			<div class="block-model__info-item model-info-total-videos">{{$data.total_videos}} {{$lang.models.list_switch_videos}}</div>
			<div class="block-model__info-item model-info-views">{{$data.model_viewed|traffic_format}} {{$lang.videos.video_details_label_views}}</div>
		</div>
	</div>
</div>
