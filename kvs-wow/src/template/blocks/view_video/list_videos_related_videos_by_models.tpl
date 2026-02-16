{{if count($data)>0}}
	<div class="related-video-models"> 
		{{assign var="list_videos_hide_headline" value="true"}}
		{{include file="include_list_videos_block_common.tpl"}}
	</div>
{{/if}}