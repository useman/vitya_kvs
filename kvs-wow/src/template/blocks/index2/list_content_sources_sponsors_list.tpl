<div id="{{$block_uid}}" class="hidden_thumbs">
    {{assign var="list_videos_show_more_link" value=$lang.urls.sponsors_videos}}
    <div class="headline">
        <h2>
            {{$lang.sponsors.list_title_index}}
        </h2>
        
		{{if $list_videos_show_more_link!=''}}
			<a class="more" href="{{$list_videos_show_more_link}}">
				<span>{{$lang.videos.load_more}}</span>
				<i class="icon-down"></i>
			</a> 
		{{/if}}   
    </div>

    <div class="box">
        <div class="list-videos">
            <div class="margin-fix" id="{{$block_uid}}_items">
                {{if count($data)>0}}
                    {{foreach item="item" from=$data}}
                        {{assign var="title" value=$item.title}}
                        <div class="item">
                            <a href="{{$lang.urls.videos_by_sponsor|replace:"%DIR%":$item.dir|replace:"%ID%":$item.content_source_id}}" title="{{$title}}">
                                <div class="img">
                                    {{if $item.status_id==0 || $item.status_id==1}}
                                        {{if $config.device=='desktop'}}
                                            {{assign var="thumb_size" value=$lang.videos.thumb_size}}
                                        {{else}}
                                            {{assign var="thumb_size" value=$lang.videos.thumb_size2}}
                                        {{/if}}
                                        <img loading="lazy" class="thumb {{if $lang.enable_thumb_lazyload=='true'}}lazy-load{{/if}}" {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-original{{else}}src{{/if}}="https://img{{$lang.content_server[$item.videos.0.server_group_id]}}.{{$config.project_name}}/{{$item.videos.0.dir_path}}/{{$item.videos.0.video_id}}/{{$thumb_size}}/{{$item.videos.0.screen_main}}.jpg" alt="{{$title}}" width="{{$thumb_size|geomsize:'width'}}" height="{{$thumb_size|geomsize:'height'}}"/>
                                    {{/if}}
                                    
                                    <span class="duration">{{$lang.sponsors.list_label_videos|count_format:"%1%":$item.total_videos}}</span>
                                </div>
                            </a>
                            <div class="item-info">
                                <a href="{{$lang.urls.videos_by_sponsor|replace:"%DIR%":$item.dir|replace:"%ID%":$item.content_source_id}}" title="{{$title}}">
                                    <strong class="title">
                                        {{$title}}
                                    </strong>
                                </a>
                            </div>
                        </div>
                    {{/foreach}}
                {{else}}
                    <div class="empty-content">{{$list_videos_empty_message|default:$lang.common_list.no_data}}</div>
                {{/if}}
            </div>
        </div>
    </div>

	{{include file="include_pagination_block_common.tpl"}}
</div>