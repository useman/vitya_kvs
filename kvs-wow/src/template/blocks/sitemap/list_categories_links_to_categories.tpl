<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
{{foreach item=item from=$data}}
	{{if $item.category_group_id>0}}
		<url>
			<loc>{{$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}</loc>
			<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
			<changefreq>weekly</changefreq>
			<priority>0.6</priority>
		</url>
		{{if $lang.enable_albums=='true' && $item.total_albums>0}}
			<url>
				<loc>{{$lang.urls.albums_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}</loc>
				<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
				<changefreq>weekly</changefreq>
				<priority>0.6</priority>
			</url>
		{{/if}}
	{{/if}}
{{/foreach}}
</urlset>