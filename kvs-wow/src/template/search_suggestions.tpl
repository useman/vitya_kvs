{{if $lang.search_suggestions.type=='searches'}}
	{{insert name="getBlock" block_id="search_results" block_name="Search Suggestions"}}
{{elseif $lang.search_suggestions.type=='mixed'}} 
	{{if $lang.enable_models=='true'}}
		{{insert name="getBlock" block_id="list_models" block_name="Model Suggestions" assign="model_results"}}
	{{/if}}
	{{if $lang.enable_categories=='true'}}
		{{insert name="getBlock" block_id="list_categories" block_name="Categories Suggestions" assign="categories_results"}}
	{{/if}}
	{{if $lang.enable_sponsors=='true'}}
		{{insert name="getBlock" block_id="list_content_sources" block_name="Sponsors Suggestions" assign="list_content_sources_results"}}
		{{insert name="getBlock" block_id="custom_list_content_sources_groups" block_name="Sponsors Groups Suggestions" assign="list_content_sources_groups_results"}}
	{{/if}}
	{{insert name="getBlock" block_id="list_videos" block_name="Video Suggestions" assign="video_results"}}
	

	{"suggestions": [
		{{$video_results|smarty:nodefaults}}
		{{if $storage.list_content_sources_sponsors_suggestions.total_count>0 && $storage.list_videos_video_suggestions.total_count>0}},{{/if}}
		{{$list_content_sources_results|smarty:nodefaults}}
		{{if ($storage.list_content_sources_sponsors_suggestions.total_count>0 || $storage.list_videos_video_suggestions.total_count>0) && $storage.list_models_model_suggestions.total_count>0}},{{/if}}
		{{$model_results|smarty:nodefaults}}
		{{if ($storage.list_content_sources_sponsors_suggestions.total_count>0 || $storage.list_videos_video_suggestions.total_count>0 || $storage.list_models_model_suggestions.total_count>0) && $storage.list_categories_categories_suggestions.total_count>0}},{{/if}}
		{{$categories_results|smarty:nodefaults}}
		{{if ($storage.list_content_sources_sponsors_suggestions.total_count>0 || $storage.list_videos_video_suggestions.total_count>0 || $storage.list_models_model_suggestions.total_count>0 || $storage.list_categories_categories_suggestions.total_count>0) && $storage.custom_list_content_sources_groups_sponsors_groups_suggestions.total_count>0}},{{/if}}
		{{$list_content_sources_groups_results|smarty:nodefaults}}
	]}
{{/if}}