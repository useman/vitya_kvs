{{if $config.device=='desktop'}} 
    {{assign var="thumb_size" value=$lang.videos.thumb_size}}
{{else}}
    {{assign var="thumb_size" value=$lang.videos.thumb_size2}}
{{/if}}
{{foreach item="item" from=$data name="data"}}
    {{if $smarty.foreach.data.iteration < 6}}
        <link fetchpriority="high" rel="preload" as="image" href="https://img{{$lang.content_server[$item.server_group_id]}}.{{$config.project_name}}/{{$item.dir_path}}/{{$item.video_id}}/{{$thumb_size}}/{{$item.screen_main}}.jpg">
    {{/if}}
{{/foreach}}
<link fetchpriority="high" rel="preload" as="image" href="{{$config.statics_url}}{{$lang.logo|default:"/img/logo.%theme%.svg"}}">