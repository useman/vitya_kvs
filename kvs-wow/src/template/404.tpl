{{assign var="page_title" value=$lang.html.error_404_title}}
{{assign var="page_description" value=$lang.html.error_404_description}}
{{assign var="page_keywords" value=$lang.html.error_404_keywords}}

{{include file="include_header_general.tpl"}}

	<div class="content custom">
		<div class="main-content">
			<div class="main-container">
				{{insert name="getBlock" block_id="list_videos" block_name="Recommended Videos"}}
			</div>
		</div>
	</div>
	{{insert name="getGlobal" global_id="search_results_similar_searches"}}

{{include file="include_footer_general.tpl"}}