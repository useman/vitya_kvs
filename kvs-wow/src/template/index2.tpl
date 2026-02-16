{{insert name="getBlock" block_id="list_videos" block_name="Preload Image" assign="preload_image"}}

{{assign var="page_title" value=$lang.html.index_title}}
{{assign var="page_description" value=$lang.html.index_description}}
{{assign var="page_keywords" value=$lang.html.index_keywords}}
{{assign var="page_rss" value=$lang.urls.rss_videos}}
{{assign var="page_canonical" value=$lang.urls.home}}
 
{{include file="include_header_general.tpl"}}

	<div class="content custom">
		<div class="main-content">
			{{if $lang.enable_sidebar=='true' && $config.device=='desktop'}}
				<div class="sidebar" id="sidebar">
					{{insert name="getAdv" place_id="right_sidebar"}}
					{{if $lang.enable_categories=='true' && $lang.enable_sidebar_categories=='true'}}
						{{insert name="getGlobal" global_id="list_categories_sidebar_top_categories_videos"}}
					{{/if}}
					{{if $lang.enable_models=='true' && $lang.enable_sidebar_models=='true'}}
						{{insert name="getGlobal" global_id="list_models_sidebar_top_models_videos"}}
					{{/if}}
					{{if $lang.enable_sponsors=='true' && $lang.enable_sidebar_sponsors=='true'}}
						{{insert name="getGlobal" global_id="list_content_sources_sidebar_top_sponsors_videos"}}
					{{/if}}
				</div>
			{{/if}}
			<div class="main-container">
				{{if $lang.enable_watched_now=='true'}}
					{{insert name="getBlock" block_id="list_videos" block_name="Videos Watched Right Now"}}
				{{/if}}
				{{insert name="getBlock" block_id="list_videos" block_name="Most Recent Videos"}}

				{{insert name="getBlock" block_id="list_content_sources" block_name="Sponsors List"}}
				{{insert name="getBlock" block_id="list_categories" block_name="Categories List"}}

				{{insert name="getBlock" block_id="list_models" block_name="Models List"}}

				{{insert name="getBlock" block_id="list_videos" block_name="Videos Pagination"}}
			</div>
		</div>
		<div class="search_seo">
			<div class="page_desc">
			<h2>{{$lang.html.seo_title|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}</h2>
			{{$lang.html.seo_text|replace:"%project_name%":$lang.project_name|smarty:nodefaults}}
			</div>
			{{insert name="getGlobal" global_id="search_results_similar_searches"}}
		</div>
	</div>

{{include file="include_footer_general.tpl"}}