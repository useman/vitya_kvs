{{foreach item="item" from=$data}}
    {{if $config.device=='desktop'}}
        {{assign var="thumb_size" value=$lang.videos.thumb_size}}
    {{else}}
        {{assign var="thumb_size" value=$lang.videos.thumb_size2}}
    {{/if}}
	<link rel="preload" as="image" href="https://img{{$lang.content_server[$item.server_group_id]}}.{{$config.project_name}}/{{$item.dir_path}}/{{$item.video_id}}/{{$thumb_size}}/{{$item.screen_main}}.jpg" />
{{/foreach}}