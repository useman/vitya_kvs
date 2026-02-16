{{if !$smarty.get.q}}
<div id="{{$block_uid}}">
	<div class="headline headline-categories">
		<h1>
			{{if $list_type=='groups'}}
				{{$group_info.title}}
			{{else}}
				{{$lang.categories.list_title_by_sorting[$sort_by]}}{{if $nav.page_now>1}}{{$lang.common_list.paginated_postfix|replace:"%1%":$nav.page_now}}{{/if}}
			{{/if}}
		</h1>
		<div class="search">
			<form action="#">
				<div>
					<div class="search-text">
						<input class="categories-input js-search-categories" data-id="{{$block_uid}}" type="text" id="categories-search" required="" autocomplete="off" name="q" placeholder="{{$lang.search_box.search_hint}}" value="">
					</div>
				</div>
			</form>
		</div>
	</div>

    <div class="list-categories search-thumb">
    </div>

    {{if count($data)>0}}
	    <div class="category-list thumb-grid"  data-categories>
            {{foreach item="item" from=$data}}
                <div class="thumb thumb-grid-item">
                    <a title="{{$item.title}}" href="{{$config.project_url}}/categories/{{$item.dir}}/">
                        <div class="thumb__img">
                            <img src="https://tn.bdsmx-porn.com/contents/videos_screenshots/473000/473059/480x270/1.webp" alt="BDSM">
                        </div>
                        <div class="thumb__buttons">

                        </div>
                        <div class="thumb__info">
                            <div class="thumb__title">{{$item.title}}</div>
                            <div class="thumb__statistics">
                                <span>
                                    <svg class="svg-icon svg-icon-video" aria-hidden="true"><use xlink:href="#video"></use></svg>
                                    {{$item.total_videos}}
                                </span>
                            </div>
                        </div>
                    </a>
                </div>
            {{/foreach}}
        </div>

        {{*assign var="pagination_custom_parameters" value="section:`$section`"*}}
        {{include file="include_pagination_block_common.tpl"}}
    {{else}}
        <div class="text">
            There is no data in this list.
        </div>
    {{/if}}
</div>
{{/if}}
