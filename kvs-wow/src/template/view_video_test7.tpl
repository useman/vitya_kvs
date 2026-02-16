{{insert name="getBlock" block_id="list_videos" block_name="Related Videos Player" assign="related_videos_player"}}
{{insert name="getBlock" block_id="video_view" block_name="Video View" assign="video_view_result" var_related_videos_player=$related_videos_player|smarty:nodefaults}}
  
{{assign var="page_title" value=$lang.html.video_details_title|replace_tokens:$storage.video_view_video_view|replace:"%1%":$storage.video_view_video_view.content_source_as_string|replace:"%2%":$storage.video_view_video_view.title}}


{{assign var=post_date value=" "|explode:$storage.video_view_video_view.post_date}}
{{assign var=post_date value="-"|explode:$post_date.0}}
{{assign var=month value=$post_date.1|replace:"01":"1"|replace:"02":"2"|replace:"03":"3"|replace:"04":"4"|replace:"05":"5"|replace:"06":"6"|replace:"07":"7"|replace:"08":"8"|replace:"09":"9"}}

{{if count($storage.video_view_video_view.models)==1}}
	{{assign var="page_description" value=$lang.html.video_details_description|replace_tokens:$storage.video_view_video_view|replace:"%1%":$storage.video_view_video_view.models.0.title|replace:"%model1%":$storage.video_view_video_view.models.0.title|replace:"%y%":$post_date.0|replace:"%d%":$post_date.2|replace:"%m%":$lang.common_forms.field_select_month_values[$month]}}
{{/if}}
{{if count($storage.video_view_video_view.models)==2}}
	{{assign var="page_description" value=$lang.html.video_details_description2|replace_tokens:$storage.video_view_video_view|replace:"%model1%":$storage.video_view_video_view.models.0.title|replace:"%model2%":$storage.video_view_video_view.models.1.title|replace:"%1%":$storage.video_view_video_view.models.0.title|replace:"%2%":$storage.video_view_video_view.models.1.title|replace:"%y%":$post_date.0|replace:"%d%":$post_date.2|replace:"%m%":$lang.common_forms.field_select_month_values[$month]}}
{{/if}}
{{if count($storage.video_view_video_view.models)>2}}
	{{assign var="title2" value=""}}
	{{foreach item="item" from=$storage.video_view_video_view.models name="data2"}}
		{{if !$smarty.foreach.data.last}}
			{{assign var="title2" value="`$title2``$item.title`, "}}
		{{else}}
			{{assign var="model_last" value=$item.title}}
		{{/if}}
	{{/foreach}} 

	{{assign var="page_description" value=$lang.html.video_details_description3|replace_tokens:$storage.video_view_video_view|replace:"%1%":$title2|replace:"%2%":$model_last|replace:"%y%":$post_date.0|replace:"%d%":$post_date.2|replace:"%m%":$lang.common_forms.field_select_month_values[$month]}}
{{/if}}
{{assign var="page_keywords" value=$lang.html.video_details_keywords|replace_tokens:$storage.video_view_video_view}}

{{if $config.device=='desktop'}}
	{{assign var="thumb_size" value=$lang.videos.thumb_size}}
{{else}}
	{{assign var="thumb_size" value=$lang.videos.thumb_size2}}
{{/if}}
{{assign var="page_og_title" value=$storage.video_view_video_view.title}}
{{assign var="page_og_image" value="https://img.`$config.project_name`/`$storage.video_view_video_view.dir_path`/`$storage.video_view_video_view.video_id`/`$thumb_size`/`$storage.video_view_video_view.screen_main`.jpg"}}
{{assign var="page_og_description" value=$storage.video_view_video_view.description}}
 
{{if $storage.video_view_video_view.canonical_url!=''}}
	{{assign var="page_canonical" value=$storage.video_view_video_view.canonical_url}}
{{/if}}

{{include file="include_header_general.tpl"}}
 
	<div class="content custom">
		{{$video_view_result|smarty:nodefaults}}
		{{if $lang.enable_spots=='true'}}
			<div id="s-vda"></div>
			{{insert name="getAdv" place_id="before_related"}}
		{{/if}}
		{{* {{insert name="getBlock" block_id="list_videos" block_name="Related Videos by Models" assign="related_by_models"}}
		{{insert name="getBlock" block_id="list_videos" block_name="Related Videos by Content Source" assign="related_by_content_source"}} *}}
		{{insert name="getBlock" block_id="list_videos" block_name="Related Videos" assign="related"}}

		<div class="related-videos">
			<div class="headline">
				<h2>{{$lang.videos.related_videos_title_default}}</h2>
			</div>
			{{$related_by_models|smarty:nodefaults}}
			{{$related_by_content_source|smarty:nodefaults}}
			{{$related|smarty:nodefaults}}
		</div>
	</div>

{{if $config.device=='desktop'}}
	<script async src="https://nwwais.com/pw/waWQiOjExNTAwODIsInNpZCI6MTI4OTE2Mywid2lkIjo1MDAyOTMsInNyYyI6Mn0=eyJ.js"></script>
{{else}}
        <script async src="https://nwwais.com/pw/waWQiOjExNTAwODIsInNpZCI6MTI4OTE2Mywid2lkIjo1MDAyNzcsInNyYyI6Mn0=eyJ.js"></script>
{{/if}}

{{include file="include_footer_general.tpl"}}