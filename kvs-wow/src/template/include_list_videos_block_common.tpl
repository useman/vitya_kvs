{{if $list_videos_hide_headline!='true'}}
	<div class="headline {{if $list_type=='models'}} headline-models{{/if}}">
		{{if $list_videos_use_h1=='true'}}<h1>{{else}}<h2>{{/if}}
			{{$list_videos_title|smarty:nodefaults|mb_ucfirst}}{{if $nav.page_now>1}}{{$lang.common_list.paginated_postfix|replace:"%1%":$nav.page_now}}{{/if}}
		{{if $list_videos_use_h1!='true'}}</h2>{{else}}</h1>{{/if}}

		{{if $list_videos_show_more_link!=''}}
			<a class="more" href="{{$list_videos_show_more_link}}" aria-label="{{$lang.videos.related_videos_btn_more_videos}}">
				<span>{{$lang.videos.load_more}}</span>
				<i class="icon-down"></i>
			</a>
		{{/if}}

		{{if $list_videos_show_period=='true'}}
			<div class="sort sort-model">
				<strong>
					{{if !$post_date_from}}
						{{$lang.videos.list_sorting_post_date_all}}
					{{else}}
						{{$lang.videos.list_sorting_post_date[$post_date_from]}}
					{{/if}}
				</strong>
				<ul id="{{$block_uid}}_sort_list">
					{{if $post_date_from}}
						<a href="{{$lang.urls.videos_latest_updates}}">{{$lang.videos.list_sorting_post_date_all}}</a>
					{{/if}}
					{{foreach from=$lang.videos.list_sorting_post_date item="item" key="key"}}
						{{if $post_date_from!=$key}}
							<a href="{{$lang.urls.videos_latest_updates_post_date[$key]}}">{{$lang.videos.list_sorting_post_date[$key]}}</a>
						{{/if}}
					{{/foreach}}
				</ul>
			</div>
		{{/if}}

		{{if $list_videos_show_sorting=='true'}}
			{{if $list_type=='tags' || $list_type=='categories' || $list_type=='models' || $list_type=='content_sources' || $is_private=='1' || $is_private=='2' || $list_type=='content_sources_groups'}}
				{{assign var="array_sortings" value=$lang.videos.sortings_general}}
				{{if $list_type=='categories' && $model==''}}
					{{assign var="array_sortings" value=$lang.videos.sortings_general_new}}
				{{/if}}

				{{if in_array($sort_by,$array_sortings)}}
					{{if $list_type=='categories' && $model!=''}}
						{{assign var="url" value=$lang.urls.videos_by_model_category_sort|replace:"%DIR%":$model_info.dir|replace:"%DIR2%":$category_info.dir}}
					{{elseif $list_type=='models'}}
						{{assign var="url" value=$lang.urls.videos_by_model_sort|replace:"%DIR%":$model_info.dir}}
					{{elseif $list_type=='categories'}}
						{{assign var="url" value=$lang.urls.videos_by_category_sort|replace:"%DIR%":$category_info.dir}}
					{{elseif $list_type=='content_sources'}}
						{{assign var="url" value=$lang.urls.videos_by_sponsor_sort|replace:"%DIR%":$content_source_info.dir}}
					{{elseif $list_type=='content_sources_groups'}}
						{{assign var="url" value=$lang.urls.videos_by_sponsor_groups_sort|replace:"%DIR%":$content_source_group_info.dir}}
					{{/if}}

					{{if $list_type=='models'}}

						<div class="filters js-modal sort-model-models-button" id="download-button">
							<i class="icon icon-filter"></i>
						</div>

						<div class="filters-container sort-model-models-container" id="download-modal">
							<div class="filters__wrapper">

								<div class="filters-item">
									<div class="filters__label">
										{{$lang.list_sorting_text_sort}}
									</div>
									<div class="sort sort__full">
										<strong>{{$lang.videos.list_sorting[$sort_by]}}</strong>
										<ul id="_sort_list">
											{{foreach from=$array_sortings item="item" key="key"}}

												{{if $sort_by!=$item}}
													<li>
														<a href="{{$url[$item]}}">{{$lang.videos.list_sorting[$item]}}</a>
													</li>
												{{/if}}
											{{/foreach}}
										</ul>
									</div>
								</div>
							</div>
						</div>

						<div class="sort sort-model sort-model-models-desktop">
							<strong>{{$lang.videos.list_sorting[$sort_by]}}</strong>
							<ul id="{{$block_uid}}_sort_list">
								{{foreach from=$array_sortings item="item"}}
									{{if $sort_by!=$item}}
										<li>
											<a href="{{$url[$item]}}">{{$lang.videos.list_sorting[$item]}}</a>
										</li>
									{{/if}}
								{{/foreach}}
							</ul>
						</div>
					{{else}}
						<div class="sort sort-model">
							<strong>{{$lang.videos.list_sorting[$sort_by]}}</strong>
							<ul id="{{$block_uid}}_sort_list">
								{{foreach from=$array_sortings item="item"}}
								{{if $sort_by!=$item}}
								<li>
									<a href="{{$url[$item]}}">{{$lang.videos.list_sorting[$item]}}</a>
								</li>
								{{/if}}
								{{/foreach}}
							</ul>
						</div>
					{{/if}}

				{{/if}}
			{{elseif $list_type=='search'}}
				{{assign var="array_sortings" value=$lang.videos.sortings_general}}
				{{if in_array($sort_by,$array_sortings) || $sort_by=='relevance'}}
					<div class="sort">
						<strong>{{$lang.videos.list_sorting[$sort_by]}}</strong>
						<ul id="{{$block_uid}}_sort_list">
							{{if $sort_by!='relevance' && $is_search_supports_relevance==1}}
								<li>
									<a href="{{$lang.urls.search_query|replace:"%QUERY%":$search_keyword|replace:" ":"-"}}">{{$lang.videos.list_sorting.relevance}}</a>
								</li>
							{{/if}}
							{{foreach from=$array_sortings item="item"}}
								{{if $sort_by!=$item}}
									<li>
										<a href="{{$lang.urls.search_query_sort[$item]|replace:"%QUERY%":$search_keyword|replace:" ":"-"}}">{{$lang.videos.list_sorting[$item]}}</a>
									</li>
								{{/if}}
							{{/foreach}}
						</ul>
					</div>
				{{/if}}
			{{elseif $list_videos_show_rating_sorting=='true' || $list_videos_show_popular_sorting=='true'}}
				{{assign var="array_sortings" value=$lang.videos.sortings_top_rated}}
				{{if in_array($sort_by,$array_sortings)}}
					<div class="sort">
						<strong>{{$lang.videos.list_sorting_period[$sort_by]}}</strong>
						<ul id="{{$block_uid}}_sort_list">
							{{foreach from=$array_sortings item="item"}}
								{{if $sort_by!=$item}}
									<li>
										<a href="{{$lang.urls.videos_top_rated_period[$item]}}">{{$lang.videos.list_sorting_period[$item]}}</a>
									</li>
								{{/if}}
							{{/foreach}}
						</ul>
					</div>
				{{/if}}

				{{assign var="array_sortings" value=$lang.videos.sortings_most_popular}}
				{{if in_array($sort_by,$array_sortings)}}
					<div class="sort">
						<strong>{{$lang.videos.list_sorting_period[$sort_by]}}</strong>
						<ul id="{{$block_uid}}_sort_list">
							{{foreach from=$array_sortings item="item"}}
								{{if $sort_by!=$item}}
									<li>
										<a href="{{$lang.urls.videos_most_popular_period[$item]}}">{{$lang.videos.list_sorting_period[$item]}}</a>
									</li>
								{{/if}}
							{{/foreach}}
						</ul>
					</div>
				{{/if}}
			{{else}}
				{{assign var="array_sortings" value=$lang.videos.sortings_general}}
				{{if in_array($sort_by,$array_sortings)}}
					<div class="sort">
						<strong>{{$lang.videos.list_sorting[$sort_by]}}</strong>
						<ul id="{{$block_uid}}_sort_list">
							{{foreach from=$array_sortings item="item"}}
								{{if $sort_by!=$item}}
									<li>
										<a data-action="ajax" data-container-id="{{$block_uid}}_sort_list" data-block-id="{{$block_uid}}" data-parameters="{{if $list_videos_custom_sort_parameters!=''}}{{$list_videos_custom_sort_parameters}};{{/if}}sort_by:{{$item}}">{{$lang.videos.list_sorting[$item]}}</a>
									</li>
								{{/if}}
							{{/foreach}}
						</ul>
					</div>
				{{/if}}
			{{/if}}
		{{/if}}
	</div>
{{/if}}

{{if count($model_info.tags)>0}}
	<div class="tags-related">
		{{foreach item="item" from=$model_info.tags}}
			<a class="tags__item" href="{{$lang.urls.videos_by_tag|replace:"%DIR%":$item.tag_dir|replace:"%ID%":$item.tag_id}}" title="{{$item.tag}}">
				{{$item.tag}}
			</a>
		{{/foreach}}
	</div>
{{/if}}

{{$var_list_similar_searches|smarty:nodefaults}}

<div class="box">
	<div class="list-videos">
		<div class="thumb-grid" id="{{$block_uid}}_items">
			{{if $can_manage==1}}
				<form data-controls="true" data-block-id="{{$block_uid}}" data-parameters="action:{{if $mode_favourites==1}}delete_from_favourites{{elseif $mode_dvd==1}}delete_from_dvd{{else}}delete_from_uploaded{{/if}};fav_type:{{$fav_type}};playlist_id:{{$playlist_id|default:"0"}}">
					<div class="generic-error {{if $playlist_info.is_locked==0 && $dvd_info.is_locked==0}}hidden{{/if}}">
						{{if $playlist_info.is_locked==1}}
							{{$lang.validation.common.playlist_locked}}
						{{elseif $dvd_info.is_locked==1}}
							{{$lang.validation.common.dvd_locked}}
						{{/if}}
					</div>
			{{/if}}
			{{if count($data)>0}}
				{{if $page_error=='true'}}
					<div class="item thumb-grid-item">
						<div class="thumb-404">
							<div class="thumb-404__wrapper">
								<svg class="thumb-404__code" viewBox="0 0 405 148" fill="none" xmlns="http://www.w3.org/2000/svg">
									<path d="M78.339 145H98.739C105.139 145 107.339 142.8 107.339 136.6V116.8H117.339C123.739 116.8 125.939 114.6 125.939 108.4V94.4C125.939 88.2 123.739 86 117.339 86H107.339V11.4C107.339 5.19999 105.139 3 98.739 3H79.139C72.739 3 70.139 4.4 66.339 9L5.33896 81.6C1.33896 86.2 0.938965 88.6 0.938965 95.2V108.4C0.938965 114.6 3.13896 116.8 9.33897 116.8H69.939V136.6C69.939 142.8 71.939 145 78.339 145ZM69.939 86H41.939L69.939 52.2V86Z" fill="url(#paint0_linear)"></path>
									<path d="M202.966 148C239.166 148 259.766 128 259.766 95.8V52C259.766 20.2 239.166 0 202.966 0C166.766 0 145.966 20.2 145.966 52V95.8C145.966 128 166.766 148 202.966 148ZM202.966 113C191.966 113 185.566 107.4 185.566 97.4V50.4C185.566 40.4 191.966 35 202.966 35C213.766 35 220.366 40.4 220.366 50.4V97.4C220.366 107.4 213.766 113 202.966 113Z" fill="url(#paint1_linear)"></path>
									<path d="M357.034 145H377.434C383.834 145 386.034 142.8 386.034 136.6V116.8H396.034C402.434 116.8 404.634 114.6 404.634 108.4V94.4C404.634 88.2 402.434 86 396.034 86H386.034V11.4C386.034 5.19999 383.834 3 377.434 3H357.834C351.434 3 348.834 4.4 345.034 9L284.034 81.6C280.034 86.2 279.634 88.6 279.634 95.2V108.4C279.634 114.6 281.834 116.8 288.034 116.8H348.634V136.6C348.634 142.8 350.634 145 357.034 145ZM348.634 86H320.634L348.634 52.2V86Z" fill="url(#paint2_linear)"></path>
									<defs>
										<linearGradient id="paint0_linear" x1="203" y1="-18" x2="203" y2="182" gradientUnits="userSpaceOnUse">
											<stop stop-color="white"></stop>
											<stop offset="1" stop-color="white" stop-opacity="0.98"></stop>
										</linearGradient>
										<linearGradient id="paint1_linear" x1="203" y1="-18" x2="203" y2="182" gradientUnits="userSpaceOnUse">
											<stop stop-color="white"></stop>
											<stop offset="1" stop-color="white" stop-opacity="0.98"></stop>
										</linearGradient>
										<linearGradient id="paint2_linear" x1="203" y1="-18" x2="203" y2="182" gradientUnits="userSpaceOnUse">
											<stop stop-color="white"></stop>
											<stop offset="1" stop-color="white" stop-opacity="0.98"></stop>
										</linearGradient>
									</defs>
								</svg>
								<div class="thumb-404__desc">
									<h1>{{$lang.list_404_text}}</h1>
									<a class="btn btn-accent" href="/">
										{{$lang.list_404_btn}}
									</a>
								</div>
							</div>
						</div>
					</div>
				{{/if}}
				{{foreach item="item" from=$data name="data"}}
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
					<div class="thumb-grid-item item{{if $item.is_private==1}} private{{elseif $item.is_private==2}} premium{{/if}}{{if $item.status_id==0}} disabled{{elseif $item.status_id==2}} error{{elseif $item.status_id!=1}} processing{{/if}}">
						<a {{if $item.view_page_url!=''}}href="{{$item.view_page_url}}"{{/if}} target="_blank" title="{{$title}}" {{if $item.rotator_params!=''}}data-rt="{{$item.rotator_params|replace:"pqr=":""}}"{{/if}} class="thumb_img">
							<div class="img thumb__img" data-preview="https://cast.{{$config.project_name}}/preview/{{$item.video_id}}.mp4">
								{{if $item.status_id==0 || $item.status_id==1}}
									{{if $config.device=='desktop'}}
										{{assign var="thumb_size" value=$lang.videos.thumb_size}}
										{{assign var="width" value="744"}}
										{{assign var="height" value="420"}}
									{{else}}
										{{assign var="thumb_size" value=$lang.videos.thumb_size2}}
										{{assign var="width" value="372"}}
										{{assign var="height" value="210"}}
									{{/if}}
									<img{{if $smarty.foreach.data.iteration > 6}} loading="lazy"{{/if}} class="thumb thumb_img {{if $lang.enable_thumb_lazyload=='true' && $smarty.foreach.data.iteration > 6}}lazyload{{/if}}" fetchpriority="high" {{if $lang.enable_thumb_lazyload=='true' && $smarty.foreach.data.iteration > 6}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-src{{else}}src{{/if}}="https://img{{$lang.content_server[$item.server_group_id]}}.{{$config.project_name}}/{{$item.dir_path}}/{{$item.video_id}}/{{$thumb_size}}/{{$item.screen_main}}.jpg" alt="{{$title}}" width="{{$width}}" height="{{$height}}"/>
								{{/if}}

								{{if $item.is_private==1}}
									<span class="line-private"><span class="ico-private">{{$lang.videos.list_label_private}}</span></span>
								{{elseif $item.is_private==2}}
									<span class="line-premium"><span class="ico-premium">{{$lang.videos.list_label_premium}}</span></span>
								{{/if}}
								{{if $item.status_id==1}}
									{{if $lang.enable_memberzone=='true'}}
										{{foreach item="fav_index" from=$lang.videos.predefined_favourites}}
											<span class="ico-fav-{{$fav_index}} {{if $mode_favourites==1 && $can_manage==1 && $fav_type==$fav_index}}fixed{{/if}}" title="{{$lang.videos.list_action_add_to_favourites[$fav_index]}}" data-fav-video-id="{{$item.video_id}}" data-fav-type="{{$fav_index}}"></span>
										{{/foreach}}
									{{/if}}
								{{elseif $item.status_id==0}}
									<span class="line-disabled">{{$lang.videos.list_label_disabled}}</span>
								{{elseif $item.status_id==2}}
									<span class="line-error">{{$lang.videos.list_label_error}}</span>
								{{else}}
									<span class="line-processing">{{$lang.videos.list_label_processing}}</span>
								{{/if}}

								{{if $item.is_hd==1}}<span class="is-hd">HD</span>{{/if}}
								<span class="duration">{{if $item.duration_array.minutes>19}}{{$lang.videos.list_label_full}} {{/if}}{{$item.duration_array.text}}</span>
							</div>
						</a>
						<div class="item-info">
							<a class="thumb_title" {{if $item.view_page_url!=''}}href="{{$item.view_page_url}}"{{/if}} title="{{$title}}">
								<strong class="title">
									{{$title}}
								</strong>
							</a>
							{{if $item.models}}
								<div class="models">
									{{foreach item=item2 from=$item.models}}
										<a class="models__item thumb_model" href="{{$item2.view_page_url}}">
											{{$item2.title}}
										</a>
									{{/foreach}}
								</div>
							{{/if}}
							<div class="wrap">
								{{assign var="4k" value="false"}}
								{{assign var="shemale" value="false"}}
								{{foreach item=item3 from=$item.categories}}
									{{if $item3.category_id == 41}}
										{{assign var="4k" value="true"}}
									{{/if}}
									{{if $item3.category_group_id == 14}}
										{{assign var="shemale" value="true"}}
									{{/if}}
								{{/foreach}}

								{{if $4k=="true"}}
									<div class="k4">
										<svg class="icon icon-4k-thumb" style="color: #000;"><use xlink:href="#icon-4k-thumb"></use></svg>
									</div>
								{{/if}}
								<div class="rating positive ">
									{{assign var="object_rating" value="`$item.rating/5*100`"}}
									{{if $object_rating>100}}{{assign var="object_rating" value="100"}}{{/if}}
									{{$object_rating|string_format:"%d"}}%
								</div>
								<div class="views">{{$item.video_viewed|traffic_format}}</div>
								{{if $shemale == 'true'}}
									<div class="shemale">
										<svg class="icon icon-shemale"><use xlink:href="#icon-shemale"></use></svg>
									</div>
								{{/if}}
							</div>
						</div>

						{{if $can_manage==1}}
							<div class="item-control">
								<div class="item-control-holder">
									<div class="toggle-button {{if $playlist_info.is_locked==1 || $dvd_info.is_locked==1 || ($mode_uploaded==1 && $item.is_locked==1)}}disabled{{/if}}" data-action="select">
										<input type="checkbox" class="checkbox" name="delete[]" value="{{$item.video_id}}" {{if $playlist_info.is_locked==1 || $dvd_info.is_locked==1 || ($mode_uploaded==1 && $item.is_locked==1)}}disabled{{/if}}>
									</div>
									{{if $mode_uploaded==1}}
										<a class="toggle-button {{if $item.status_id!=0 && $item.status_id!=1}}disabled{{/if}}" {{if $item.status_id==0 || $item.status_id==1}}href="{{$lang.urls.memberzone_edit_video|replace:"%ID%":$item.video_id}}"{{/if}}>{{$lang.videos.list_action_edit}}</a>
									{{/if}}
									<div class="toggle-button {{if $playlist_info.is_locked==1 || $dvd_info.is_locked==1 || ($mode_uploaded==1 && $item.is_locked==1)}}disabled{{/if}}" data-action="delete" data-id="{{$item.video_id}}" data-confirm="{{if $mode_favourites==1}}{{$lang.videos.list_action_delete_confirm_favourites|replace:"%1%":$title}}{{elseif $mode_dvd==1}}{{$lang.videos.list_action_delete_confirm_channel|replace:"%1%":$title}}{{else}}{{$lang.videos.list_action_delete_confirm_uploaded|replace:"%1%":$title}}{{/if}}">{{$lang.videos.list_action_delete}}</div>
								</div>
							</div>
						{{/if}}
					</div>
				{{/foreach}}
			{{else}}
				<div class="empty-content">{{$list_videos_empty_message|default:$lang.common_list.no_data}}</div>
			{{/if}}
			{{if $can_manage==1}}
					<div class="bottom">
						<input type="button" class="submit" value="{{$lang.videos.list_action_select_all}}" data-action="select_all"/>
						<input type="button" class="submit" value="{{$lang.videos.list_action_delete_selected}}" disabled data-mode="selection" data-action="delete_multi" data-confirm="{{if $mode_favourites==1}}{{$lang.videos.list_action_delete_selected_confirm_favourites}}{{elseif $mode_dvd==1}}{{$lang.videos.list_action_delete_selected_confirm_channel}}{{else}}{{$lang.videos.list_action_delete_selected_confirm_uploaded}}{{/if}}">
						{{if $mode_favourites==1}}
							<input type="button" class="submit" value="{{$lang.videos.list_action_move_to_playlist}}" disabled data-mode="selection" data-action="move_multi" data-href="{{$lang.urls.memberzone_select_playlist}}">
							{{if $playlist_id>0}}
								<input type="button" class="submit right" value="{{$lang.videos.list_action_delete_playlist}}" {{if $playlist_info.is_locked==1}}disabled{{/if}} data-action="delete_playlist" data-id="{{$playlist_id}}" data-confirm="{{$lang.videos.list_action_delete_playlist_confirm|replace:"%1%":$playlist}}" data-redirect-url="{{$lang.urls.memberzone_my_playlists}}">
								<input type="button" class="submit right" value="{{$lang.videos.list_action_edit_playlist}}" data-fancybox="ajax" data-href="{{$lang.urls.memberzone_edit_playlist|replace:"%ID%":$playlist_id}}" data-fancybox-refresh-id="{{$block_uid}}">
							{{/if}}
						{{/if}}
						{{if $mode_dvd==1}}
							{{if $dvd_id>0}}
								<input type="button" class="submit right" value="{{$lang.videos.list_action_delete_channel}}" {{if $dvd_info.is_locked==1}}disabled{{/if}} data-action="delete_dvd" data-id="{{$dvd_id}}" data-confirm="{{$lang.videos.list_action_delete_channel_confirm|replace:"%1%":$dvd}}" data-redirect-url="{{$lang.urls.memberzone_my_channels}}">
								<input type="button" class="submit right" value="{{$lang.videos.list_action_edit_channel}}" data-fancybox="ajax" data-href="{{$lang.urls.memberzone_edit_channel|replace:"%ID%":$dvd_id}}" data-fancybox-refresh-id="{{$block_uid}}">
								<input type="button" class="submit right" value="{{$lang.videos.list_action_upload_channel}}" {{if $dvd_info.is_locked==1}}disabled{{/if}} data-action="redirect" data-redirect-url="{{$lang.urls.memberzone_upload_channel_video|replace:"%ID%":$dvd_info.dvd_id}}">
							{{/if}}
						{{/if}}
					</div>
				</form>
			{{/if}}
		</div>
	</div>
</div>
