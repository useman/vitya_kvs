{{if $sort_by=='relevance'}}
	{{assign var="sort_by" value=""}}
{{/if}}
{{if $pagination_variable=='' && $nav.var_from!=''}}
	{{assign var="pagination_variable" value=$nav.var_from}}
{{/if}}
{{if $list_videos_show_more_link!='' && $show_pagination!='true'}}
	<a class="more-pagination" href="{{$list_videos_show_more_link}}">
		<span>{{$lang.videos.load_more}}</span>
		<i class="icon-down"></i>
	</a>
{{elseif ($lang.pagination.mode=='more' || $pagination_use_load_more=='true') && $pagination_use_pages!='true'}}
	{{if $nav.show==1 && $nav.next!=''}}
		<div class="load-more" id="{{$block_uid}}_pagination">
			<a href="{{if $pagination_no_links!=''}}#{{$pagination_no_links}}{{else}}{{$nav.next|truncate_url_params}}{{/if}}" data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-append-items-to="{{$block_uid}}_items" data-max-queries="{{$nav.page_total-1}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:{{$nav.page_now+1}}">
				{{if $pagination_no_links=='related'}}
					<span class="text">
						{{if $config.device=='mobile'}}
							{{$lang.common_list.load_more_related_m}}
						{{else}}
							{{$lang.common_list.load_more_related}}
						{{/if}}
					</span>
					<i class="icon-down"></i>
				{{else}}
					{{$lang.common_list.load_more}}
				{{/if}}
			</a>
		</div>
	{{/if}}
{{else}}
	{{if $nav.show==1}}
		{{if $show_pagination_index=='true' && $config.locale!=''}}
			{{assign var="pagination_trim" value="/`$config.locale`/"}}
		{{/if}}
		<div class="pagination" id="{{$block_uid}}_pagination">
			<div class="pagination-holder">
				<ul>
					{{if $nav.is_first!=1}}
					    {{if $nav.page_now >= 3}}
                            <li class="first">
                                <a href="{{if $list_type=='multi_categories'}}/videos_list.php?category_ids={{$smarty.get.category_ids}}{{elseif $pagination_no_links!='' && $ajax=='true'}}#{{$pagination_no_links}}{{else}}{{$pagination_url_prefix}}{{$nav.first}}{{/if}}"{{if $ajax=='true'}} data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:01"{{/if}}>
                                    {{*$lang.pagination.first_page*}}
                                    <svg viewBox="0 0 24 24">
                                        <path fill="currentColor" d="M18.41,16.59L13.82,12L18.41,7.41L17,6L11,12L17,18L18.41,16.59M6,6H8V18H6V6Z">
                                        </path>
                                    </svg>
                                </a>
                            </li>
                        {{/if}}
						<li class="prev">
                            <a class="link" aria-label="{{$lang.pagination.prev_page}}" href="{{if $list_type=='multi_categories'}}/videos_list.php?category_ids={{$smarty.get.category_ids}}&from={{$nav.page_now-1}}{{elseif $pagination_no_links!='' && $ajax=='true'}}#{{$pagination_no_links}}{{else}}{{$pagination_url_prefix}}{{$nav.previous}}{{/if}}"{{if $ajax=='true'}} data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:{{$nav.page_now-1}}"{{/if}}>
                                <svg viewBox="0 0 24 24">
                                    <path fill="currentColor" d="M15.41,16.58L10.83,12L15.41,7.41L14,6L8,12L14,18L15.41,16.58Z"></path>
                                </svg>
                            </a>
						</li>
					{{else}}
						<li class="prev no_link"><span class="link"></span></li>
					{{/if}}
					{{if ($nav.page_str_left_jump!='')}}
						<li class="jump"><a href="{{if $list_type=='multi_categories'}}/videos_list.php?category_ids={{$smarty.get.category_ids}}&from={{$nav.page_str_left_jump_number}}{{elseif $pagination_no_links!='' && $ajax=='true'}}#{{$pagination_no_links}}{{else}}{{$pagination_url_prefix}}{{$nav.page_str_left_jump}}{{/if}}"{{if $ajax=='true'}} data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:{{$nav.page_str_left_jump_number}}"{{/if}}>{{$lang.pagination.jump_left}}</a></li>
					{{/if}}

					{{section name=index start=0 step=1 loop=$nav.page_str}}
						{{if $nav.page_str[index]!=''}}
							<li class="page"><a href="{{if $list_type=='multi_categories'}}/videos_list.php?category_ids={{$smarty.get.category_ids}}&from={{$nav.page_num[index]|intval}}{{elseif $pagination_no_links!='' && $ajax=='true'}}#{{$pagination_no_links}}{{else}}{{$pagination_url_prefix}}{{$nav.page_str[index]|replace:$pagination_trim:"/"}}{{/if}}"{{if $ajax=='true'}} data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:{{$nav.page_num[index]|intval}}"{{/if}}>{{$nav.page_num[index]|intval}}</a></li>
						{{else}}
							<li class="page-current"><span>{{$nav.page_num[index]|intval}}</span></li>
						{{/if}}
					{{/section}}

					{{if ($nav.page_str_right_jump!='')}}
						<li class="jump">
                            <a href="{{if $list_type=='multi_categories'}}/videos_list.php?category_ids={{$smarty.get.category_ids}}&from={{$nav.page_str_right_jump_number}}{{elseif $pagination_no_links!='' && $ajax=='true'}}#{{$pagination_no_links}}{{else}}{{$pagination_url_prefix}}{{$nav.page_str_right_jump|replace:$pagination_trim:"/"}}{{/if}}"{{if $ajax=='true'}} data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:{{$nav.page_str_right_jump_number}}"{{/if}}>{{$lang.pagination.jump_right}}
                            </a>
                        </li>
					{{/if}}
					{{if $nav.is_last!=1}}
						<li class="next">
						    <a class="link" aria-label="{{$lang.pagination.next_page}}" href="{{if $list_type=='multi_categories'}}/videos_list.php?category_ids={{$smarty.get.category_ids}}&from={{$nav.page_now+1}}{{elseif $pagination_no_links!='' && $ajax=='true'}}#{{$pagination_no_links}}{{else}}{{$pagination_url_prefix}}{{$nav.next|replace:$pagination_trim:"/"}}{{/if}}"{{if $ajax=='true'}} data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:{{$nav.page_now+1}}"{{/if}}>
						        <svg viewBox="0 0 24 24">
						            <path fill="currentColor" d="M8.59,16.58L13.17,12L8.59,7.41L10,6L16,12L10,18L8.59,16.58Z"></path>
						        </svg>
						    </a>
                        </li>
                        {{if $nav.page_now <= ($nav.page_total - 2)}}
                            <li class="last">
                                <a href="{{if $list_type=='multi_categories'}}/videos_list.php?category_ids={{$smarty.get.category_ids}}&from={{$nav.page_total}}{{elseif $pagination_no_links!='' && $ajax=='true'}}#{{$pagination_no_links}}{{else}}{{$pagination_url_prefix}}{{$nav.last|replace:$pagination_trim:"/"}}{{/if}}"{{if $ajax=='true'}} data-action="ajax" data-container-id="{{$block_uid}}_pagination" data-block-id="{{$block_uid}}" data-parameters="{{if $pagination_custom_parameters!=''}}{{$pagination_custom_parameters}};{{/if}}sort_by:{{$sort_by}};{{$pagination_variable|default:"from"}}:{{$nav.page_total}}"{{/if}}>
                                    {{*$lang.pagination.last_page*}}
                                    <svg viewBox="0 0 24 24">
                                        <path fill="currentColor" d="M5.59,7.41L10.18,12L5.59,16.59L7,18L13,12L7,6L5.59,7.41M16,6H18V18H16V6Z"></path>
                                    </svg>
                                </a>
                            </li>
                        {{/if}}
					{{else}}
						<li class="next no_link"><span class="link"></span></li>
					{{/if}}
				</ul>
			</div>
		</div>
	{{/if}}
{{/if}}
