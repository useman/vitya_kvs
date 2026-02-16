<div id="{{$block_uid}}">
	<div class="headline">
		<h1>
			{{if $smarty.get.type_sort=='az'}}
				{{$lang.sponsors.list_title_by_sorting.title2}}
			{{else}}
				{{$lang.sponsors.list_title_by_sorting[$sort_by]}}
			{{/if}}
			{{if $nav.page_now>1}}{{$lang.common_list.paginated_postfix|replace:"%1%":$nav.page_now}}{{/if}}
		</h1>

		{{assign var="array_sortings" value=$lang.sponsors.sortings_videos}}
		<div class="sort filter-channels">
			<strong>
				{{if $smarty.get.type_sort=='az'}}
					{{$lang.sponsors.list_sorting.title2}}
				{{else}}
					{{$lang.sponsors.list_sorting[$sort_by]}}
				{{/if}}
			</strong>
			<ul id="{{$block_uid}}_sort_list">
				{{if $smarty.get.type_sort!='az'}}
					<li>
						<a href="{{$lang.urls.sponsors_videos_sort.title2}}">{{$lang.sponsors.list_sorting.title2}}</a>
					</li>
				{{/if}}
				{{if $smarty.get.type_sort!='za'}}
					<li>
						<a href="{{$lang.urls.sponsors_videos_sort.title}}">{{$lang.sponsors.list_sorting.title}}</a>
					</li>
				{{/if}}
				{{foreach from=$array_sortings item="item"}}
					{{if $sort_by!=$item && $item!='title'}}
						<li>
							<a href="{{$lang.urls.sponsors_videos_sort[$item]}}">{{$lang.sponsors.list_sorting[$item]}}</a>
						</li>
					{{/if}}
				{{/foreach}}
			</ul>
		</div>

		{{if $lang.enable_albums=='true'}}
			<div class="sort">
				<span class="icon type-video"></span>
				<strong>{{$lang.sponsors.list_switch_videos}}</strong>
				<ul>
					<li><a href="{{$lang.urls.sponsors_albums}}">{{$lang.sponsors.list_switch_albums}}</a></li>
				</ul>
			</div>
		{{/if}}
	</div>
	<div class="box">
		<div class="list-sponsors">
			<div class="margin-fix" id="{{$block_uid}}_items">
				{{if count($data)>0}}
					{{foreach item="item" from=$data}}
						<div class="headline">
							<h2>{{$item.title}}</h2>
							<a class="more" href="{{$lang.urls.videos_by_sponsor|replace:"%DIR%":$item.dir|replace:"%ID%":$item.content_source_id}}">
								<span>{{$lang.sponsors.list_cs.all_videos|replace:"%1%":$item.total_videos}}</span>
							</a>
						</div>
						<div class="box">
							<div class="list-videos">
								<div class="thumb-grid">
									{{foreach item="item2" from=$item.videos}}
									    {{query_kvs select="count" table="`$config.tables_prefix`categories_videos" assign="category_4k" where_video_id=$item2.video_id where_category_id=41}}
										<div class="thumb-grid-item item{{if $item2.is_private==1}} private{{elseif $item2.is_private==2}} premium{{/if}}{{if $item2.status_id==0}} disabled{{elseif $item2.status_id==2}} error{{elseif $item2.status_id!=1}} processing{{/if}}">
											<a {{if $item2.view_page_url!=''}}href="{{$item2.view_page_url}}"{{/if}} title="{{$item2.title}}" {{if $item2.rotator_params!=''}}data-rt="{{$item2.rotator_params|replace:"pqr=":""}}"{{/if}}>
												<div class="img thumb__img" data-preview="https://cast.{{$config.project_name}}/preview/{{$item2.video_id}}.mp4">
													{{if $item2.status_id==0 || $item2.status_id==1}}
														<img loading="lazy" class="thumb {{if $lang.enable_thumb_lazyload=='true'}}lazy-load{{/if}}" {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-original{{else}}src{{/if}}="https://img{{$lang.content_server[$item2.server_group_id]}}.{{$config.project_name}}/{{$item2.dir_path}}/{{$item2.video_id}}/{{$lang.videos.thumb_size}}/{{$item2.screen_main}}.jpg" alt="{{$item2.title}}" {{if $lang.enable_thumb_scrolling=='true'}}data-cnt="{{$item2.screen_amount}}"{{/if}} {{if $item2.is_private==0 && $item2.formats[$lang.videos.preview_video_format_standard].file_url!=''}}data-preview="{{$item2.formats[$lang.videos.preview_video_format_standard].file_url}}"{{/if}} {{if $item2.is_private==2 && $item2.formats[$lang.videos.preview_video_format_premium].file_url!=''}}data-preview="{{$item2.formats[$lang.videos.preview_video_format_premium].file_url}}"{{/if}} width="{{$lang.videos.thumb_size|geomsize:'width'}}" height="{{$lang.videos.thumb_size|geomsize:'height'}}"/>
													{{/if}}

													{{if $item2.is_hd==1}}<span class="is-hd">HD</span>{{/if}}
													<span class="duration">{{if $item2.duration_array.minutes>19}}{{$lang.videos.list_label_full}} {{/if}}{{$item2.duration_array.text}}</span>
												</div>
											</a>
											<div class="item-info">
												<a {{if $item2.view_page_url!=''}}href="{{$item2.view_page_url}}"{{/if}} title="{{$item2.title}}">
													<strong class="title">
														{{$item2.title}}
													</strong>
												</a>
												{{if $item2.models}}
													<div class="models">
														{{foreach item=item3 from=$item2.models}}
															<a class="models__item" href="{{$item3.view_page_url}}">
																{{$item3.title}}
															</a>
														{{/foreach}}
													</div>
												{{/if}}
												<div class="wrap">
													{{if $category_4k=="1"}}
														<div class="k4">
                                                            <svg class="icon icon-4k-thumb" style="color: #000;"><use xlink:href="#icon-4k-thumb"></use></svg>
														</div>
													{{/if}}
													<div class="rating positive ">
														{{assign var="object_rating" value="`$item2.rating/5*100`"}}
														{{if $object_rating>100}}{{assign var="object_rating" value="100"}}{{/if}}
														{{$object_rating|string_format:"%d"}}%
													</div>
													<div class="views">{{$item2.video_viewed|traffic_format}}</div>
												</div>
											</div>
										</div>
									{{/foreach}}
								</div>
							</div>
						</div>
					{{/foreach}}
				{{else}}
					<div class="empty-content">{{$lang.common_list.no_data}}</div>
				{{/if}}
			</div>
		</div>
	</div>
	{{include file="include_pagination_block_common.tpl"}}
</div>
