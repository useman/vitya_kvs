<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:video="http://www.google.com/schemas/sitemap-video/1.1"
        xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">
	{{foreach name=data item=item from=$data}}
	{{assign var="title1" value=""}}
	{{if $item.content_source.title!=''}}
		{{assign var="title1" value=$item.content_source.title|replace:" ":""}}
		{{assign var="title1" value="[`$title1`] - "}}
	{{/if}}
	{{if count($item.models)>0}}
		{{assign var="title2" value=" - "}}
		{{foreach item="item2" from=$item.models name="data2"}}
			{{if !$smarty.foreach.data2.last}}
				{{assign var="title2" value="`$title2``$item2.title` - "}}
			{{else}}
				{{assign var="title2" value="`$title2``$item2.title`"}} 
			{{/if}}
		{{/foreach}}
	{{/if}}
	{{assign var="title" value="`$title1``$item.title``$title2`"}}
	{{if $config.device=='desktop'}}
		{{assign var="thumb_size" value=$lang.videos.thumb_size}}
	{{else}}
		{{assign var="thumb_size" value=$lang.videos.thumb_size2}}
	{{/if}}
	<url>
		<loc>{{$item.view_page_url}}</loc>
		<lastmod>{{$item.post_date|date_format:"%Y-%m-%d"}}</lastmod>
		<changefreq>weekly</changefreq>
		<priority>0.8</priority>
		<image:image>
			<image:loc>https://img{{$lang.content_server[$item.server_group_id]}}.{{$config.project_name}}/{{$item.dir_path}}/{{$item.video_id}}/{{$thumb_size}}/{{$item.screen_main}}.jpg</image:loc>
			<image:caption><![CDATA[{{$title|truncate:100:"":true}}]]></image:caption>
		</image:image>
		<video:video>
			<video:thumbnail_loc>https://img{{$lang.content_server[$item.server_group_id]}}.{{$config.project_name}}/{{$item.dir_path}}/{{$item.video_id}}/{{$thumb_size}}/{{$item.screen_main}}.jpg</video:thumbnail_loc>
			<video:title><![CDATA[{{$title|truncate:100:"":true}}]]></video:title>
			<video:description><![CDATA[{{$item.description}}]]></video:description>
			<video:duration>{{$item.duration}}</video:duration>

			{{if $item.server_group_id>0}}
				{{assign var="postfix" value=$lang.videos.sitemap_format_standard}}
				{{if $item.is_private==2}}
					{{assign var="postfix" value=$lang.videos.sitemap_format_premium}}
				{{/if}}
				{{if $item.formats[$postfix].file_url!=''}}
					<video:content_loc>{{$item.formats[$postfix].file_url}}</video:content_loc>
				{{/if}}
			{{/if}}

			<video:rating>{{if $item.rating|default:0>5}}5{{else}}{{$item.rating|default:0|number_format:1}}{{/if}}</video:rating>
			<video:view_count>{{$item.video_viewed}}</video:view_count>
			<video:publication_date>{{$item.added_date|date_format:"%Y-%m-%d"}}</video:publication_date>
			{{assign var="categories" value=""}} 
			{{if count($item.categories)>0}}
				{{foreach from=$item.categories item="item2" name="data2"}}
					{{assign var="categories" value="`$categories`, `$item2.title`"}}
				{{/foreach}}
				<video:category><![CDATA[{{$categories|truncate:95:"...":true}}]]></video:category>
			{{/if}}
		</video:video>
	</url>
	{{/foreach}}
</urlset>