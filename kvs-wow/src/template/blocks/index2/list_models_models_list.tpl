<div id="{{$block_uid}}">
    {{assign var="list_videos_show_more_link" value=$lang.urls.models_videos}}
	<div class="headline">
		<h2>
			{{$lang.models.list_title_index}}{{if $nav.page_now>1}}{{$lang.common_list.paginated_postfix|replace:"%1%":$nav.page_now}}{{/if}}
		</h2>
		{{if $list_videos_show_more_link!=''}}
			<a class="more" href="{{$list_videos_show_more_link}}">
				<span>{{$lang.videos.load_more}}</span>
				<i class="icon-down"></i>
			</a> 
		{{/if}}   
	</div>
	<div class="box">
		<div class="list-models swiper image-slider1">
			<div class="margin-fix swiper-wrapper" id="{{$block_uid}}_items">
				{{if count($data)>0}}
					{{foreach item="item" from=$data}}
						<a class="item swiper-slide" href="{{$lang.urls.videos_by_model|replace:"%DIR%":$item.dir|replace:"%ID%":$item.model_id}}" title="{{$item.title}}" style="margin: 0;">
							<div class="img">
								{{if $item.screenshot1!=''}}
									<img loading="lazy" class="thumb{{if $lang.enable_thumb_lazyload=='true'}} lazy-load{{/if}}" {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-original{{else}}src{{/if}}="{{$item.base_files_url}}/{{$item.screenshot1}}" alt="{{$item.title}}"/>
								{{else}}
									<span class="no-thumb">{{$lang.models.list_label_no_image}}</span>
								{{/if}}
								<div class="videos">{{$item.total_videos}}</div>
								{{if $item.country_id!='' && $item.country_id!='0'}}
									<span title="{{$list_countries[$item.country_id]}}" class="country">
										<img loading="lazy" {{if $lang.enable_thumb_lazyload=='true'}}class="lazy-load"{{/if}} {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-original{{else}}src{{/if}}="{{$lang.urls.list_countries_code_src}}{{$lang.list_countries_code[$item.country_id]}}.svg">
									</span>
								{{/if}}
							</div>
							{{assign var="shemale" value="false"}}
							{{foreach item=item3 from=$item.tags}}
								{{if $item3.tag_id == $lang.shemale.tag_id}}
									{{assign var="shemale" value="true"}}
								{{/if}}
							{{/foreach}}
							<strong class="title">
								{{$item.title}}
								{{if $shemale == 'true'}}
									<svg class="icon icon-shemale"><use xlink:href="#icon-shemale"></use></svg>
								{{/if}}
							</strong>
						</a>
					{{/foreach}}

					<a class="item swiper-slide" href="{{$lang.urls.models_videos}}" style="margin: 0;">
						<div class="img">
							<div class="no-thumb btn">
								<span>{{$lang.btn.see_all}}</span>
								<i class="icon-down"></i>
							</div>
						</div>
					</a>
				{{else}}
					<div class="empty-content">{{$lang.common_list.no_data}}</div>
				{{/if}}
			</div>
            <div class="image-slider__buttons">
                <div class="image-slider__button swiper-button-prev" id="swiperPrev" style="left: 5px;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="6" height="10" viewBox="0 0 6 10" fill="none">
                        <path
                            d="M0.162909 4.6098L4.70779 0.159755C4.8129 0.0567477 4.95323 1.83024e-07 5.10285 1.56863e-07C5.25247 1.30702e-07 5.39279 0.0567476 5.49791 0.159755L5.83261 0.487394C6.0504 0.700889 6.0504 1.04788 5.83261 1.26105L2.01616 4.99793L5.83685 8.73895C5.94196 8.84196 6 8.97928 6 9.1257C6 9.27228 5.94196 9.4096 5.83685 9.51269L5.50215 9.84025C5.39695 9.94325 5.25671 10 5.10708 10C4.95746 10 4.81714 9.94325 4.71202 9.84025L0.162909 5.38614C0.0575428 5.2828 -0.000329549 5.14484 2.30442e-06 4.99817C-0.0003296 4.85094 0.0575427 4.71305 0.162909 4.6098Z"
                            fill="white" />
                    </svg>
                </div>
                <div class="image-slider__button swiper-button-next" id="swiperNext" style="right: 5px;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="6" height="10" viewBox="0 0 6 10" fill="none">
                        <path
                            d="M5.83709 4.6098L1.29221 0.159755C1.1871 0.0567477 1.04677 1.83024e-07 0.897152 1.56863e-07C0.74753 1.30702e-07 0.607207 0.0567476 0.50209 0.159755L0.167391 0.487394C-0.0504 0.700889 -0.0504 1.04788 0.167391 1.26105L3.98384 4.99793L0.163155 8.73895C0.0580373 8.84196 -1.56999e-06 8.97928 -1.59559e-06 9.1257C-1.62122e-06 9.27228 0.0580372 9.4096 0.163155 9.51269L0.497853 9.84025C0.603054 9.94325 0.743293 10 0.892916 10C1.04254 10 1.18286 9.94325 1.28798 9.84025L5.83709 5.38614C5.94246 5.2828 6.00033 5.14484 6 4.99817C6.00033 4.85094 5.94246 4.71305 5.83709 4.6098Z"
                            fill="white" />
                    </svg>
                </div>
            </div>
		</div>
	</div>

</div>