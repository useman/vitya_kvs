<?xml version="1.0" encoding="UTF-8"?>

{{if $smarty.request.type==''}}

<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
	<sitemap>
		<loc>{{$lang.urls.sitemap}}?type=other</loc>
		<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
	</sitemap>

	{{insert name="getBlock" block_id="list_videos" block_name="Sitemaps Videos"}}
	{{if $lang.enable_models=='true'}}
		{{insert name="getBlock" block_id="list_models" block_name="Sitemaps Models"}}
	{{/if}}
	{{if $lang.enable_categories=='true'}}
		<sitemap>
			<loc>{{$lang.urls.sitemap}}?type=categories</loc>
			<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
		</sitemap>
	{{/if}}
	{{if $lang.enable_sponsors=='true'}}
		<sitemap>
			<loc>{{$lang.urls.sitemap}}?type=sponsors</loc>
			<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
		</sitemap>
	{{/if}}
</sitemapindex>

{{elseif $smarty.request.type=='videos'}}
	{{insert name="getBlock" block_id="list_videos" block_name="Links To Videos"}}

{{elseif $smarty.request.type=='models'}}
	{{insert name="getBlock" block_id="list_models" block_name="Links To Models"}}

{{elseif $smarty.request.type=='tags'}}
	{{insert name="getBlock" block_id="list_tags" block_name="Links To Tags"}}

{{elseif $smarty.request.type=='categories'}}
	{{insert name="getBlock" block_id="list_categories" block_name="Links To Categories"}}

{{elseif $smarty.request.type=='sponsors'}}
	{{insert name="getBlock" block_id="list_content_sources" block_name="Links To Sponsors"}}

{{elseif $smarty.request.type=='other'}}

<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
	<url>
		<loc>{{$lang.urls.home}}</loc>
		<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
		<changefreq>hourly</changefreq>
		<priority>1.0</priority>
	</url>
	<url>
		<loc>{{$lang.urls.videos_latest_updates}}</loc>
		<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
		<changefreq>hourly</changefreq>
		<priority>1.0</priority>
	</url>
	<url>
		<loc>{{$lang.urls.videos_top_rated}}</loc>
		<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
		<changefreq>hourly</changefreq>
		<priority>1.0</priority>
	</url>
	<url>
		<loc>{{$lang.urls.videos_most_popular}}</loc>
		<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
		<changefreq>hourly</changefreq>
		<priority>1.0</priority>
	</url>
	{{if $lang.enable_categories=='true'}}
		<url>
			<loc>{{$lang.urls.categories_videos}}</loc>
			<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
			<changefreq>weekly</changefreq>
			<priority>1.0</priority>
		</url>
	{{/if}}
	{{if $lang.enable_models=='true'}}
		<url>
			<loc>{{$lang.urls.models_videos}}</loc>
			<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
			<changefreq>weekly</changefreq>
			<priority>1.0</priority>
		</url>
	{{/if}}
	{{if $lang.enable_sponsors=='true'}}
		<url>
			<loc>{{$lang.urls.sponsors_videos}}</loc>
			<lastmod>{{$smarty.now|date_format:"%Y-%m-%d"}}</lastmod>
			<changefreq>weekly</changefreq>
			<priority>1.0</priority>
		</url>
	{{/if}}
</urlset>

{{/if}}