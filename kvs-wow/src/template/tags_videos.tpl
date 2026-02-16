{{assign var="page_title" value=$lang.html.tags_videos_title}}
{{assign var="page_description" value=$lang.html.tags_videos_description}}
{{assign var="page_keywords" value=$lang.html.tags_videos_keywords}}
{{assign var="page_canonical" value=$lang.urls.tags_videos}}

{{include file="include_header_general.tpl"}}

<div class="content">
	<div class="main-content">
		<div class="main-container">
			{{insert name="getBlock" block_id="list_tags" block_name="Tags List"}}
		</div>
	</div>

	{{* SEO text start *}}{{if $lang.html.tags_videos_seo_text!=''}}
		<p class="text">
			{{$lang.html.tags_videos_seo_text|replace_tokens|smarty:nodefaults}}
		</p>
	{{/if}}{{* SEO text end *}}
</div>

{{include file="include_footer_general.tpl"}}