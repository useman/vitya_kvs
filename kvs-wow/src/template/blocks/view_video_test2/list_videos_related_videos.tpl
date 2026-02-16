<div class="related-video" id="{{$block_uid}}"> 
	{{*
    {{if ($storage.list_videos_related_videos_by_models.total_count<4 && $storage.list_videos_related_videos_by_content_source.total_count<8) || $smarty.get.from4>1 || true}}

		{{assign var="list_videos_hide_headline" value="true"}}
		{{include file="include_list_videos_block_common.tpl"}}
	{{/if}}

	*}}

    <!--RELATED_VIDEOS_DO-NOT-REMOVE-->
   {{*
   {{assign var="pagination_no_links" value="related"}}
    {{assign var="ajax" value="true"}}
    {{assign var="pagination_use_load_more" value="true"}}
    {{include file="include_pagination_block_common.tpl"}}
    *}}
    <div class="load-more">
        <a href="#load-related" id="load-related" data-video-id="<!--RELATED_VIDEOS_VIDEO_ID_DO-NOT-REMOVE-->" data-count="12" data-offset="12">
            <span class="text">
                {{if $config.device=='mobile'}}
                    {{$lang.common_list.load_more_related_m}}
                {{else}}
                    {{$lang.common_list.load_more_related}}
                {{/if}}
            </span>
            <i class="icon-down"></i>
        </a>
    </div>
</div>