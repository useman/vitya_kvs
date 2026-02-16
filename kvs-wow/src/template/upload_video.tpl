{{assign var="page_title" value=$lang.html.memberzone_my_video_upload_title}}
{{assign var="page_description" value=$lang.html.memberzone_my_video_upload_description}}
{{assign var="page_keywords" value=$lang.html.memberzone_my_video_upload_keywords}}
{{assign var="page_canonical" value=$lang.urls.memberzone_upload}}

{{include file="include_header_general.tpl"}}

    {{insert name="getBlock" block_id="custom_video_edit" block_name="Video Edit"}}
	{{insert name="getGlobal" global_id="search_results_similar_searches"}}
    
{{include file="include_footer_general.tpl"}}